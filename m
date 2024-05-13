From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Mon, 13 May 2024 23:41:14 +0000
Message-ID: <310847.rc1599213457@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1599213457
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

```suggestion
  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];

  env.NIX_CFLAGS_COMPILE = "-std=c89";
```
This package looks for CFLAGS, so it can be passed with `NIX_CFLAGS_COMPILE`.
