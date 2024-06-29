From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_sile:_0.14.17_=E2=86=92_0.15.5?=
Date: Sat, 29 Jun 2024 21:39:57 +0000
Message-ID: <323256.rc1660006754@nixpkgs.nixlore.dev>
In-Reply-To: <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
References: <323256@nixpkgs.nixlore.dev> <323256.patch.778b4f84011e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323256#discussion_r1660006754
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/sile/default.nix b/pkgs/tools/typesetting/sile/default.nix
> @@ -1,27 +1,29 @@
>  { lib
>  , stdenv
>  , darwin
> -, fetchurl
> +, fetchurl, zstd
>  , makeWrapper
>  , pkg-config
> -, poppler_utils

I'm a bit confused about all of those formatting and reorder changes that enlarge the diff (for so no real reason so it seems). I also noticed your other reformat PR upstream:

https://github.com/sile-typesetter/sile/pull/2081

What is the reason behind all of this changes? Which expression should lead the formatting standard? BTW we have nowadays a consensus sort of regarding formatting, it is contained in the package [`nixfmt-rfc-style`](https://search.nixos.org/packages?channel=unstable&show=nixfmt-rfc-style&from=0&size=15&sort=relevance&type=packages&query=nixfmt).

Whatever decision you'll go with, I'd suggest to apply a `nixfmt` + consistent argument reordering, and then perform the changes related to the update itself - it will make the PR a bit easier to review. Another option is to discard any of the formatting changes, and minimize the diff as much as possible, which is also legitimate.
