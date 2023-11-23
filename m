From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: unstable-2023-04-23 -> unstable-2023-10-22; harec: unstable-2023-04-23 -> unstable-2023-10-23
Date: Thu, 23 Nov 2023 13:42:10 +0000
Message-ID: <266456.rc1403405993@nixpkgs.nixlore.dev>
In-Reply-To: <266456.rc1403350407@nixpkgs.nixlore.dev>
References: <266456@nixpkgs.nixlore.dev> <266456.rc1403350407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266456#discussion_r1403405993
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hare/hare/default.nix b/pkgs/development/compilers/hare/hare/default.nix
> @@ -51,29 +55,25 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      cp config.example.mk config.mk
> +      makeFlagsArray+=(
> +        PREFIX="${builtins.placeholder "out"}"
> +        HARECACHE="$(mktemp -d --tmpdir harecache.XXXXXXXX)"
> +        BINOUT="$(mktemp -d --tmpdir bin.XXXXXXXX)"
> +        PLATFORM="${platform}"
> +        ARCH="${arch}"
> +      )

With the exception of `HARECACHE` and `BINOUT`, they would. I've put them all together in `makeFlagsArray` so that the make flags are not split between `makeFlags` and `makeFlagsArray`.

But if it the ones that work on `makeFlags` should necessarily be in it, I can move them there.
