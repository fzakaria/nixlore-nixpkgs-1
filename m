From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Fri, 12 Jan 2024 21:37:16 +0000
Message-ID: <280572.rc1450946412@nixpkgs.nixlore.dev>
In-Reply-To: <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.patch.da2ccc5719c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1450946412
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "-DLLVM_ENABLE_PIC=OFF"
> +    "-DLLVM_BUILD_STATIC=ON"
> +    "-DLLVM_LINK_LLVM_DYLIB=off"
> +  ] ++ lib.optionals ((stdenv.hostPlatform != stdenv.buildPlatform) && !(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [
> +    "-DLLVM_TABLEGEN_EXE=${buildLlvmTools.llvm}/bin/llvm-tblgen"
> +  ];
> +
> +  outputs = [ "out" ];

Isn't this the default?
