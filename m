From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_19: fix building libclc, add aliases
Date: Mon, 16 Sep 2024 02:27:13 +0000
Message-ID: <336465.rc1760462349@nixpkgs.nixlore.dev>
In-Reply-To: <336465.rc1759977926@nixpkgs.nixlore.dev>
References: <336465@nixpkgs.nixlore.dev> <336465.rc1759977926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336465#discussion_r1760462349
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/libclc.nix b/pkgs/development/compilers/llvm/common/libclc.nix
> @@ -16,10 +18,18 @@ stdenv.mkDerivation rec {
> [...]
>      ./libclc/libclc-gnu-install-dirs.patch
> -  ];
> +  ] # LLVM 19 changes how host tools are looked up.
> +    # Need to remove NO_DEFAULT_PATH and the PATHS arguments for find_program
> +    # so CMake can actually find the tools in nativeBuildInputs.
> +    # https://github.com/llvm/llvm-project/pull/105969
> +    ++ lib.optional (lib.versionAtLeast release_version "19") (fetchpatch {
> +      url = "https://github.com/llvm/llvm-project/pull/105969/commits/e8b910246d0c7c3d9fff994f71c6f8a48ec09a50.patch";

Done.
