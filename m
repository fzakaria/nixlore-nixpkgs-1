From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `amazon-ec2-amis.nix` is out of date and 23.11 AMIs have not been built yet
Date: Fri, 02 Feb 2024 19:11:46 +0000
Message-ID: <285881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285881
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
This issue is two-fold:
1. 23.11 AMIs have not been generated yet, despite [23.11 having been released](https://nixos.org/blog/announcements) a few months ago.
2. The list of AMIs we maintain [in code](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-ec2-amis.nix) does not contain all AMIs that do exist on AWS.

If [this blog post](http://jackkelly.name/blog/archives/2020/08/30/building_and_importing_nixos_amis_on_ec2/) is to be believed, NixOS publishes official AMIs under the owner `owner-id=080433136561`. (Side issue: it would be helpful if the NixOS foundation could formally testify to this somewhere publicly, so that users don't have to rely on blog post hearsay.)

Pilfering some jq-fu from that blog post, we can find AMIs that have no corresponding entry in `amazon-ec2-amis.nix`:
```
❯ aws ec2 describe-images \
    --region us-west-2 \
    --filters Name=owner-id,Values=080433136561 \
  | jq '.Images | map(select(.Architecture == "arm64")) | sort_by(.CreationDate) | reverse | map({ ImageId, Description }) | .[0]'
{
  "ImageId": "ami-07dfadedb6493942b",
  "Description": "NixOS 23.05.555.52869451b83 aarch64-linux"
}
```

I propose that we tackle these issues with automation:
* We write a script to auto-generate `amazon-ec2-amis.nix`,
* Then instructions for the AMI generation are added to NixOS release playbook (I assume such a thing exists?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285881
