terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "linux-VM" {
  ami             = "ami-00d2dbb426772b03a"
  instance_type   = "t3.micro"
  key_name        = "terraform"
  security_groups = ["default"]
  tags = {
    Name = "Alien_Terraform_Linux_VM"
  }
}