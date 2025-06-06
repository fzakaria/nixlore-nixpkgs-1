From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otb (OTBMosaicHeaderTest1.cxx.o)
Date: Fri, 06 Jun 2025 10:15:17 +0000
Message-ID: <413822.c2948782382@nixpkgs.nixlore.dev>
In-Reply-To: <413822@nixpkgs.nixlore.dev>
References: <413822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413822#issuecomment-2948782382
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@daspk04

I can reproduce the success build `nix build github:NixOS/nixpkgs/nixos-25.05#otb --rebuild` by mounting ext4 block on /tmp with the following step
```
dd if=/dev/zero of=block.img bs=10M count=1000
mkfs.ext4 block.img
sudo mount -o loop block.img /tmp
nix build github:NixOS/nixpkgs/nixos-25.05#otb --rebuild
```

Regarding your case to reproduce the build failure
```
dd if=/dev/zero of=block.img bs=10M count=1000
mkfs.btrfs block.img
sudo mount -o loop block.img /tmp
nix build github:NixOS/nixpkgs/nixos-25.05#otb --rebuild
```
