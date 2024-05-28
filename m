From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] freebsd: various improvements and new packages
Date: Tue, 28 May 2024 16:04:13 +0000
Message-ID: <315176.rc1617562036@nixpkgs.nixlore.dev>
In-Reply-To: <315176.rc1616641811@nixpkgs.nixlore.dev>
References: <315176@nixpkgs.nixlore.dev> <315176.rc1616641811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315176#discussion_r1617562036
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix b/pkgs/os-specific/bsd/freebsd/pkgs/locales.nix
> @@ -0,0 +1,51 @@
> [...]
> +  localedef,
> +  allLocales ? true,
> +  locales ? [ "en_US.UTF-8" ],
> +}:
> +let
> +  build =
> +    name: needsLocaledef:
> +    mkDerivation {

This is without a doubt the most elegant way to tackle this build using the infrastructure we have set up for building packages out of the FreeBSD source tree. Each derivation is invoking a separate makefile in a separate directory and has a separate set of build inputs to ensure no cross-contamination.

The alternative would be basically overriding buildPhase and installPhase to build and install with several makefiles.

What is the downside of many small derivations, even if they're not user-facing?
