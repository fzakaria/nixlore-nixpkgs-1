From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Tue, 02 Jul 2024 23:11:21 +0000
Message-ID: <324155.rc1663266214@nixpkgs.nixlore.dev>
In-Reply-To: <324155.rc1663221801@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.rc1663221801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1663266214
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/pam-reattach/default.nix b/pkgs/os-specific/darwin/pam-reattach/default.nix
> @@ -19,10 +19,10 @@ stdenv.mkDerivation rec {
> [...]
>      }"
>      "-DENABLE_CLI=ON"
> -  ] ++ lib.optional (!stdenv.isAarch64) "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
> +  ] ++ lib.optional  (darwin.apple_sdk ? sdk) "-DCMAKE_LIBRARY_PATH=${darwin.apple_sdk.sdk}/usr/lib";
>  
>    buildInputs = [ openpam ]
> -    ++ lib.optional (!stdenv.isAarch64) darwin.apple_sdk.sdk;
> +    ++ lib.optional (darwin.apple_sdk ? sdk) darwin.apple_sdk.sdk;

this patch doesn't work for me on sdk 10.12 x64 darwin.
```
/tmp/nix-build-pam_reattach-1.3.drv-0/source/src/xpc.h:29:10: fatal error: 'xpc/xpc.h' file not found
#include <xpc/xpc.h>
```
so i think darwin.apple_sdk.sdk needs to be conditionally included for now. I changed the check to just look for sdk < 11 and left the cmake changes out to avoid rebuilds.

[edit] tho made the CMAKE_OSX_ARCHITECTURES simplification as it doesn't trigger a rebuild
