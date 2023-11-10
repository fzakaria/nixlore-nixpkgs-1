From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/sudo: bring in line with release notes
Date: Fri, 10 Nov 2023 16:49:22 +0000
Message-ID: <262790.c1806073624@nixpkgs.nixlore.dev>
In-Reply-To: <262790@nixpkgs.nixlore.dev>
References: <262790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262790#issuecomment-1806073624
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What should I do if I got locked out of my machine? I can login as my user, but I can't run nixos-rebuild or anything. I don't remember the password for root either & disabled SSH login too. This is an EC2 VM. None of the connect options seem to be working... I think a few of VMs are affected...

not a place to ask for help but since you seem to be in a bad situation:
 - attach affected EBS to a working EC2 instance and modify what you need, perhaps removing an entry in bootloader to load older generation would be the easiest
 - not sure how ec2 serial console works but pretty sure you can use it to boot to an older generation too
 - if you have access to bootloader, you can gain root access in stage1 with cmdline
