From: "skeuchel" <skeuchel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Fix incorrect hash for riscv/ppc patch
Date: Wed, 13 Mar 2024 09:12:06 +0000
Message-ID: <295535.c1993883153@nixpkgs.nixlore.dev>
In-Reply-To: <295535@nixpkgs.nixlore.dev>
References: <295535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295535#issuecomment-1993883153
X-GitHub-Login: skeuchel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation. I did not know that `fetchpatch` does more than `fetchurl`, and indeed my hash came from `nix-prefetch-url`. A bit weird is that the build works for me for both hashes, i.e. both compile from this PR and the commit from the previous PR work for me:

```
nix build github:NixOS/nixpkgs/d791de1005aa89f61c41ee078fb9f318b9efb90f#pkgsCross.ppc64.systemdMinimal
nix build github:NixOS/nixpkgs/51a023952a8854f52868e11318427dfbd7759c17#pkgsCross.ppc64.systemdMinimal
```
