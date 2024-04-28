From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AMI ami-0fc7825fe890f87d1 (NixOS 23.05) missing from AWS region eu-west-1
Date: Sun, 28 Apr 2024 17:35:53 +0000
Message-ID: <307519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307519
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AMI for NixOS 23.05 in `eu-west-1` does not exist.

This is the AMI shown on the NixOS home page (getting-started page):

![image](https://github.com/NixOS/nixpkgs/assets/399535/a503aa80-75bf-4949-8379-10f3e0696f09)

NixOps complains:

```
Exception: AMI ‘ami-0fc7825fe890f87d1’ does not exist in region ‘eu-west-1’
```

https://github.com/NixOS/nixpkgs/blob/07971d69f7530bcb41644c965edd6193cf1ad850/nixos/modules/virtualisation/amazon-ec2-amis.nix#L544

And indeed `aws` shows the AMI does not exist:

```
% aws ec2 describe-images --image-ids=ami-0fc7825fe890f87d1 --region eu-west-1 
{
    "Images": []
}
```


Other AMIs from that section do work, e.g. this shows output: `aws ec2 describe-images --image-ids=ami-0d6ee9d5e1c985df6 --region eu-central-1`

https://github.com/NixOS/nixpkgs/blob/07971d69f7530bcb41644c965edd6193cf1ad850/nixos/modules/virtualisation/amazon-ec2-amis.nix#L555

---
GitHub: https://github.com/NixOS/nixpkgs/issues/307519
