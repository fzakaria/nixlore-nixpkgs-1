From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libieee1284: fix building for musl with GCC 14
Date: Sat, 14 Sep 2024 08:25:06 +0000
Message-ID: <341769.rc1759695561@nixpkgs.nixlore.dev>
In-Reply-To: <341769.patch.9030f18586ce@nixpkgs.nixlore.dev>
References: <341769@nixpkgs.nixlore.dev> <341769.patch.9030f18586ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341769#discussion_r1759695561
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libieee1284/default.nix b/pkgs/development/libraries/libieee1284/default.nix
> @@ -14,10 +14,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
> -    # Fix build on Musl.
> -    (fetchpatch {
> -      url = "https://raw.githubusercontent.com/void-linux/void-packages/861ac185a6b60134292ff93d40e40b5391d0aa8e/srcpkgs/libieee1284/patches/musl.patch";
> -      sha256 = "03xivd6z7m51i5brlmzs60pjrlqyr4561qlnh182wa7rrm01x5y6";
> +    (fetchurl {
> +      name = "musl.patch";

It's a bit nicer to see the name of the package that patches relate to at a glance.
```suggestion
      name = "libieee1284-musl.patch";
```
