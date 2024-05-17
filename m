From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moneydance: restrict supported platforms to linux
Date: Fri, 17 May 2024 09:57:39 +0000
Message-ID: <312409.rc1604677727@nixpkgs.nixlore.dev>
In-Reply-To: <312409.patch.1184c6ad949c@nixpkgs.nixlore.dev>
References: <312409@nixpkgs.nixlore.dev> <312409.patch.1184c6ad949c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312409#discussion_r1604677727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moneydance/package.nix b/pkgs/by-name/mo/moneydance/package.nix
> @@ -53,7 +53,11 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "An easy to use and full-featured personal finance app that doesn't compromise your privacy";
>      sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
>      license = lib.licenses.unfree;
> -    platforms = jdk.meta.platforms;
> +    # Darwin refers to Zulu Java, which breaks the evaluation of this derivation
> +    # for some reason

zulu java doesn't seem have an argument named `openjfx`, which seems to be causing the error.
```
 error: function 'anonymous lambda' called with unexpected argument 'openjfx'

       at /Users/anna/src/nix.1/pkgs/development/compilers/zulu/common.nix:1:1:
```
