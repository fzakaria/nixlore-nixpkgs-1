From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: change various flags to allow x64 darwin to default to sdk 11.0 when ready
Date: Sun, 07 Jul 2024 15:31:03 +0000
Message-ID: <324155.rc1667716588@nixpkgs.nixlore.dev>
In-Reply-To: <324155.rc1663221801@nixpkgs.nixlore.dev>
References: <324155@nixpkgs.nixlore.dev> <324155.rc1663221801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324155#discussion_r1667716588
X-GitHub-Login: toonn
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

I think this is correct, xpc is currently patched out in the source releases I believe so getting it from the SDK is appropriate.
