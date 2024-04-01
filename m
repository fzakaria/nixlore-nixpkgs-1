From: "dtzSiFive" <dtzSiFive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Mon, 01 Apr 2024 13:00:45 +0000
Message-ID: <280572.rc1546309412@nixpkgs.nixlore.dev>
In-Reply-To: <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1546309412
X-GitHub-Login: dtzSiFive
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ninjaFlags = [ "-v " ];
> +  cmakeFlags = [
> +    "-DLLVM_BUILD_TOOLS=ON"
> +    # Install headers as well
> +    "-DLLVM_INSTALL_TOOLCHAIN_ONLY=OFF"
> +    "-DMLIR_TOOLS_INSTALL_DIR=${placeholder "out"}/bin/"
> +    "-DLLVM_ENABLE_IDE=OFF"
> +    "-DLLD_INSTALL_PACKAGE_DIR=${placeholder "out"}/lib/cmake/mlir"

Probably this should be `MLIR_INSTALL_PACKAGE_DIR` not `LLD_INSTALL_PACKAGE_DIR`?

(Thanks for working on this!)
