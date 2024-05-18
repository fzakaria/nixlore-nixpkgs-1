From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: fix darwin build errors due to missing `IOKit` framework
Date: Sat, 18 May 2024 14:01:56 +0000
Message-ID: <312654.rc1605794718@nixpkgs.nixlore.dev>
In-Reply-To: <312654.rc1605788224@nixpkgs.nixlore.dev>
References: <312654@nixpkgs.nixlore.dev> <312654.rc1605788224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312654#discussion_r1605794718
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
> @@ -30,5 +36,7 @@ rustPlatform.buildRustPackage rec {
>      license = with licenses; [ mit ];
>      mainProgram = "rcp";
>      maintainers = with maintainers; [ wykurz ];
> +    # = note: Undefined symbols for architecture x86_64: "_utimensat"
> +    broken = stdenv.isDarwin && stdenv.isx86_64;

@wegank , unfortunately that does not seem to solve it.

There are two packages marked as broken due to `_utimensat`:
- rustpython
- rubyfmt

Interestingly enough, a patch in `qemu` from some time ago says it should have been fixed in SDK 11:

```nix
# QEMU upstream does not demand compatibility to pre-10.13, so 9p-darwin
# support on nix requires utimensat fallback. The patch adding this fallback
# set was removed during the process of upstreaming this functionality, and
# will still be needed in nix until the macOS SDK reaches 10.13+.
```
