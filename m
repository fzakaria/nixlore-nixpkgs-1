From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/qemu-vm: add option to specify security model to use for a shared directory
Date: Sat, 20 Apr 2024 12:07:26 +0000
Message-ID: <287821.c2067653617@nixpkgs.nixlore.dev>
In-Reply-To: <287821@nixpkgs.nixlore.dev>
References: <287821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287821#issuecomment-2067653617
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for keeping you waiting. I just did some testing and the `mapped-xattr` mode is indeed causing some trouble.
Besides breaking the boot in the initrd (it looks like binaries in `/nix/store` don't have the executable bit), it's also causing all tests that use the `copy_from_vm` command (some permission issue with `/tmp/shared`).

I haven't figured out what's wrong, in fact the mapping using extended attributes appears to be working. Here's a proof:
![2024-04-20 13:18:35](https://github.com/NixOS/nixpkgs/assets/2817565/44a48c3d-357f-412b-ae18-2a9c3beee17d)
