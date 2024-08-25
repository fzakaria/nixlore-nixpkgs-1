From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freebsd: set `BOOTSTRAPPING` when building for Linux
Date: Sun, 25 Aug 2024 23:28:35 +0000
Message-ID: <337351.rc1730453383@nixpkgs.nixlore.dev>
In-Reply-To: <337351.rc1730450881@nixpkgs.nixlore.dev>
References: <337351@nixpkgs.nixlore.dev> <337351.rc1730450881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337351#discussion_r1730453383
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/pkgs/mkDerivation.nix
> @@ -89,6 +89,7 @@ lib.makeOverridable (
>        # Since STRIP in `makeFlags` has to be a flag, not the binary itself
>        STRIPBIN = "${stdenv'.cc.bintools.targetPrefix}strip";
>      }
> +    // lib.optionalAttrs (!stdenv.hostPlatform.isFreeBSD) { BOOTSTRAPPING = true; }

> That would override packages that set env themselves.

Easy fix: `env = attrs.env // { BOOTSTRAPPING = true; }`.

> If we're going to switch to env then everything should switch to it.

True but that's not a reason to introduce more uses of a deprecated feature.
