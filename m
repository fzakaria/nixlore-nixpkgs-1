From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `amazon-ec2-amis.nix` is out of date and 23.11 AMIs have not been built yet
Date: Sun, 10 Mar 2024 12:26:03 +0000
Message-ID: <285881.c1987209933@nixpkgs.nixlore.dev>
In-Reply-To: <285881@nixpkgs.nixlore.dev>
References: <285881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285881#issuecomment-1987209933
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I wrote that blog post. I don't remember finding anything anywhere that said `080433136561` is the true source of official NixOS AMIs, though it does seem to be the case for the official ones to date. I think I inferred it by working backwards, looking up the owner id of an image that does exist in `amazon-ec2-amis.nix`:
```sh
$ aws --region us-east-1 ec2 describe-images --image-ids ami-0a061ca437b63df33 | jq '.Images[0].OwnerId'
"080433136561"
```
I recently noticed that some other account has started uploading 23.11 images, but since I have no way to confirm they're legit, there's no way I'm running them in my AWS account:

![Screenshot 2024-03-10 at 22-09-00 AMI Catalog EC2 us-east-1](https://github.com/NixOS/nixpkgs/assets/231483/96494379-4f49-46a0-82fa-5f72f9d1450a)

BTW, I've filed https://github.com/NixOS/nixos-homepage/issues/1325 for the busted home page. I have no idea what generates the page, so I can't PR it.

There's also a bunch of useful context at https://discourse.nixos.org/t/ami-for-nixos-23-11/36860:

@arianvp says:
> The NixOS infra team created a new AWS account for AMIs (as we were uncomfortable giving me access to the account they’re currently uploaded in as that hosts also other stuff that I don’t want access to at all).

So I guess that explains the account switch. @arianvp: Can we get a public page that says which account has the official AMIs, so people know these are trustworthy? I can go back and update my blog once things are confirmed for 23.11 and beyond.

Also #292886 should close off this issue.
