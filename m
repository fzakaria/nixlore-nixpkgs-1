From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/amazon-init: user-data script is unable to perform aws s3 downloads using AWS CLI
Date: Thu, 21 Mar 2024 13:58:37 +0000
Message-ID: <297725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297725
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`user-data` script runs inside the `amazon-init` systemd service, which lacks `awscli2` package in `PATH`: https://github.com/NixOS/nixpkgs/blob/6af7e814afb3b62171eee1edc31989ee61528d25/nixos/modules/virtualisation/amazon-init.nix#L14

This is especially breaking for [AWS CDK](https://docs.aws.amazon.com/cdk/v2/guide/home.html) [EC2 UserData](https://docs.aws.amazon.com/cdk/api/v2/python/aws_cdk.aws_ec2/UserData.html) construct, where [`add_s3_download_command`](https://docs.aws.amazon.com/cdk/api/v2/python/aws_cdk.aws_ec2/UserData.html#aws_cdk.aws_ec2.UserData.add_s3_download_command) [generates shell code which calls `aws s3 cp` command](https://github.com/kusl/aws-cli/blob/5788ebf76ea907177e8415f4900f3f0baf077463/packages/%40aws-cdk/aws-ec2/lib/user-data.ts#L158)

### Steps To Reproduce

Put `aws` command in `user-data` bash script and run EC2 instance. Check logs using `journalctl -u amazon-init -e`.

### Expected behavior

`aws` commands called in user-data script work.

### Screenshots

```
Mar 21 13:54:23 ip-10-0-94-65.eu-central-1.compute.internal amazon-init-start[920]: attempting to fetch configuration from EC2 user data...
Mar 21 13:54:23 ip-10-0-94-65.eu-central-1.compute.internal amazon-init-start[923]: /etc/ec2-metadata/user-data: line 3: aws: command not found
```

### Additional context

The issue was originally mentioned here: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2011931823.

### Notify maintainers

@arianvp

### Metadata

```console
# nix shell --inputs-from /etc/nixos nixpkgs#nix-info --command nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.80, NixOS, 23.11 (Tapir), 23.11.20240304.617579a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`

# nix flake metadata /etc/nixos
Resolved URL:  path:/etc/nixos
Locked URL:    path:/etc/nixos?lastModified=1710975364&narHash=sha256-OTO7sQeEEir1emQ%2BBL5IUsVVG2MEZKUWevE9KARYO/U%3D
Description:   BQS server NixOS configuration flake
Path:          /nix/store/7vp6xf4ka4f3zcyb2rxxgghypika1ldl-source
Last modified: 2024-03-20 22:56:04
Inputs:
└───nixpkgs: github:nixos/nixpkgs/617579a787259b9a6419492eaac670a5f7663917
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297725
