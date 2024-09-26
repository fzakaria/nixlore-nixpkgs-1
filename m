From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.dmt-core: init at 2.1.0
Date: Thu, 26 Sep 2024 16:14:30 +0000
Message-ID: <336002.rc1777393611@nixpkgs.nixlore.dev>
In-Reply-To: <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev> <336002.patch.26f54e81f9e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002#discussion_r1777393611
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/verilogae/default.nix b/pkgs/development/python-modules/verilogae/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  buildPhase = ''
> +    export CC="${llvmPackages.clang}/bin/clang"
> +    export CXX="${llvmPackages.clang}/bin/clang++"
> +
> +    export CARGO_BUILD_RUSTFLAGS="-L${llvmPackages.libllvm}/lib -lLLVMCore -lLLVMCodeGen -lLLVMTarget -lLLVMAnalysis -lLLVMSupport -lLLVMInstCombine -lLLVMTransformUtils -lLLVMScalarOpts -lLLVMInstrumentation"
> +
> +    export LD_LIBRARY_PATH="${llvmPackages.libllvm}/lib:${pkgs.libxml2}/lib:${ncurses.dev}/lib:$LD_LIBRARY_PATH"
> +    export PKG_CONFIG_PATH="${pkgs.libxml2}/lib/pkgconfig:${ncurses.dev}/lib/pkgconfig:$PKG_CONFIG_PATH"

Are you trying to get something like `rustPlatform.bindgenHook` here? Try to replace with that (in `nativeBuildInputs`) instead.
