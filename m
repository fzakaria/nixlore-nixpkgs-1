From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] flang,flang-rt: init for LLVM 21+
Date: Thu, 27 Mar 2025 01:24:35 +0000
Message-ID: <391942.rc2015277145@nixpkgs.nixlore.dev>
In-Reply-To: <391942.rc2008301117@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev> <391942.rc2008301117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942#discussion_r2015277145
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang-rt/default.nix b/pkgs/development/compilers/llvm/common/flang-rt/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +    "-DCMAKE_Fortran_COMPILER=${flang-unwrapped}/bin/flang"
> +    "-DCMAKE_Fortran_COMPILER_WORKS=ON"
> +    "-DCMAKE_Fortran_COMPILER_SUPPORTS_F90=ON"
> +    "-DCLANG_DIR=${libclang.dev}/lib/cmake/clang"
> +    "-DMLIR_DIR=${mlir.dev}/lib/cmake/mlir"
> +    "-DLLVM_DIR=${libllvm.dev}/lib/cmake/llvm"
> +    "-DLLVM_ENABLE_RUNTIMES=flang-rt"
> +  ];

Done, should be using these across the board now.
