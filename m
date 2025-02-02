From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rutabaga_gfx: fix building with llvm
Date: Sun, 02 Feb 2025 14:58:04 +0000
Message-ID: <376889.rc1938511345@nixpkgs.nixlore.dev>
In-Reply-To: <376889.rc1938474822@nixpkgs.nixlore.dev>
References: <376889@nixpkgs.nixlore.dev> <376889.rc1938474822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376889#discussion_r1938511345
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rutabaga_gfx/package.nix b/pkgs/by-name/ru/rutabaga_gfx/package.nix
> @@ -40,8 +40,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      decode = "base64 -d";
> +      hash = "sha256-RL9W2nU3bVuNu23eNOyY6Ne6Lm5xz8bBvTqvyskFSPc=";
> +    })
>    ];
>  
> +  preConfigure = lib.optionalString stdenv.hostPlatform.useLLVM ''
> +    export USE_CLANG=1
> +  '';

It's to prevent this error outside `pkgsLLVM`:
```
       >   = note: /nix/store/gx5qlmsiccjv8v39l0mpikksl1pgssnw-binutils-2.43.1/bin/ld: cannot find -lc++: No such file or directory
       >           collect2: error: ld returned 1 exit status
       >
       >
       > warning: `rutabaga_gfx_ffi` (lib) generated 1 warning
       > error: could not compile `rutabaga_gfx_ffi` (lib) due to 1 previous error; 1 warning emitted
       > make: *** [Makefile:47: build] Error 101
```
