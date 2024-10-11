From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] man-db: fix build on Darwin (second attempt)
Date: Fri, 11 Oct 2024 20:58:56 +0000
Message-ID: <347936.rc1797418641@nixpkgs.nixlore.dev>
In-Reply-To: <347936.rc1797412762@nixpkgs.nixlore.dev>
References: <347936@nixpkgs.nixlore.dev> <347936.rc1797412762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347936#discussion_r1797418641
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/man-db/default.nix b/pkgs/tools/misc/man-db/default.nix
> @@ -14,6 +14,9 @@
>  , zstd
>  }:
>  
> +let
> +  useLibiconvReal = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD;

The way I like to do this is to name the attrset argument, then shadow the variable that's the most obvious.

```nix
useLibiconvReal = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD;
libiconv = if useLibiconvReal then args.libiconvReal else args.libiconv;
```
