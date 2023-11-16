From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbps: 0.59.1 -> 0.59.2; fix build
Date: Thu, 16 Nov 2023 21:32:09 +0000
Message-ID: <267383.rc1396370146@nixpkgs.nixlore.dev>
In-Reply-To: <267383.rc1396340699@nixpkgs.nixlore.dev>
References: <267383@nixpkgs.nixlore.dev> <267383.rc1396340699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267383#discussion_r1396370146
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/xbps/default.nix b/pkgs/tools/package-management/xbps/default.nix
> @@ -17,14 +17,9 @@ stdenv.mkDerivation rec {
> [...]
> -    (fetchpatch {
> -      url = "https://github.com/void-linux/xbps/commit/db1766986c4389eb7e17c0e0076971b711617ef9.patch";
> -      hash = "sha256-CmyZdsHStPsELdEgeJBWIbXIuVeBhv7VYb2uGYxzUWQ=";
> -    })
>    ];
>  
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error=unused-result -Wno-error=deprecated-declarations";
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error";

```
-Wno-error=unused-result -Wno-cpp
```
also works and does not need the substitute in place.  I opted to leave warnings as warnings to avoid breakage when new compiler versions are used, as the fix for this downstream seems to be to just disable the warnings.

nonetheless, will implement your suggestions. thanks for all the reviews.
