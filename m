From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freebsd: set `BOOTSTRAPPING` when building for Linux
Date: Sun, 25 Aug 2024 23:19:57 +0000
Message-ID: <337351.rc1730450881@nixpkgs.nixlore.dev>
In-Reply-To: <337351.patch.df1ec7d0937f@nixpkgs.nixlore.dev>
References: <337351@nixpkgs.nixlore.dev> <337351.patch.df1ec7d0937f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337351#discussion_r1730450881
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

```suggestion
    // lib.optionalAttrs (!stdenv.hostPlatform.isFreeBSD) { env.BOOTSTRAPPING = true; }
```
