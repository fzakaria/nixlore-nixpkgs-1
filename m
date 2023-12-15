From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teeworlds: apply patch for CVE-2021-43518
Date: Fri, 15 Dec 2023 10:48:42 +0000
Message-ID: <274336.rc1427833660@nixpkgs.nixlore.dev>
In-Reply-To: <274336.patch.b680d961a85c@nixpkgs.nixlore.dev>
References: <274336@nixpkgs.nixlore.dev> <274336.patch.b680d961a85c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274336#discussion_r1427833660
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/teeworlds/default.nix b/pkgs/games/teeworlds/default.nix
> @@ -21,6 +21,11 @@ stdenv.mkDerivation rec {
>      # Can't use fetchpatch or fetchpatch2 because of https://github.com/NixOS/nixpkgs/issues/32084
>      # Using fetchurl instead is also not a good idea, see https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-727223713
>      ./rename-VERSION-to-VERSION.txt.patch
> +    (fetchpatch {
> +      name = "CVE-2021-43518.patch";
> +      url = "https://salsa.debian.org/games-team/teeworlds/-/raw/a6c4b23c1ce73466e6d89bccbede70e61e8c9cba/debian/patches/CVE-2021-43518.patch";

```suggestion
      url = "https://github.com/teeworlds/teeworlds/commit/91e5492d4c210f82f1ca6b43a73417fef5463368.patch";
```
Why fetch the patch from a third party when you can fetch it directly from the original source? The only real difference is the use of `minimum()` vs `min()`. Both functions exist and seem to work identically. Teeworlds changed all uses of `min()` to `minimum()` in https://github.com/teeworlds/teeworlds/pull/2924 for no real reason other than a smaller diff to DDNet. No imports or function definitions were changed, so I think using either one is fine.
