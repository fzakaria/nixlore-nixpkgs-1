From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freebsd: set `BOOTSTRAPPING` when building for Linux
Date: Tue, 03 Sep 2024 02:28:51 +0000
Message-ID: <337351.rc1741356619@nixpkgs.nixlore.dev>
In-Reply-To: <337351.rc1730450881@nixpkgs.nixlore.dev>
References: <337351@nixpkgs.nixlore.dev> <337351.rc1730450881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337351#discussion_r1741356619
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
> @@ -89,6 +89,7 @@ lib.makeOverridable (
>        # Since STRIP in `makeFlags` has to be a flag, not the binary itself
>        STRIPBIN = "${stdenv'.cc.bintools.targetPrefix}strip";
>      }
> +    // lib.optionalAttrs (!stdenv.hostPlatform.isFreeBSD) { BOOTSTRAPPING = true; }

I pushed an additional commit which moves all the environment variables in this file to env.
