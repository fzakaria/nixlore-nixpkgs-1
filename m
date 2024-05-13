From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agrep: fix build failure
Date: Mon, 13 May 2024 23:40:20 +0000
Message-ID: <310847.rc1599212861@nixpkgs.nixlore.dev>
In-Reply-To: <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
References: <310847@nixpkgs.nixlore.dev> <310847.patch.6cb3a29b13e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310847#discussion_r1599212861
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/agrep/default.nix b/pkgs/tools/text/agrep/default.nix
> @@ -1,33 +1,42 @@
> [...]
> -    sha256 = "14addnwspdf2mxpqyrw8b84bb2257y43g5ccy4ipgrr91fmxq2sk";
> +    hash = "sha256-2J4bw5BVZgTEcIn9IuD5Q8/L+8tldDbToDefuxDf85g=";
>    };
> 
>    # Related: https://github.com/Wikinaut/agrep/pull/11
>    prePatch = lib.optionalString (stdenv.hostPlatform.isMusl || stdenv.isDarwin) ''
>      sed -i '1i#include <sys/stat.h>' checkfil.c newmgrep.c recursiv.c
>    '';

```suggestion
```
This PR has already been merged.
https://github.com/Wikinaut/agrep/commit/b56355bfebd0e3e63379b50c19c03579707bb619
