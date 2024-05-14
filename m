From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Tue, 14 May 2024 00:01:43 +0000
Message-ID: <310847.rc1599224271@nixpkgs.nixlore.dev>
In-Reply-To: <310847.rc1599213457@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.rc1599213457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1599224271
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,42 @@
> [...]
> 
>    # Related: https://github.com/Wikinaut/agrep/pull/11
>    prePatch = lib.optionalString (stdenv.hostPlatform.isMusl || stdenv.isDarwin) ''
>      sed -i '1i#include <sys/stat.h>' checkfil.c newmgrep.c recursiv.c
>    '';
> +
> +  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" "CC+=-std=c89" ];
> +

Oops, this seems to break Linux (GCC) builds. 
Please use the following code instead.

```nix
  env = lib.optionalAttrs stdenv.cc.isClang {
    NIX_CFLAGS_COMPILE = "-std=c89";
  };
```
