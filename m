From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: add shared libs and split llvm
Date: Fri, 08 Dec 2023 17:42:32 +0000
Message-ID: <271379.rc1420831226@nixpkgs.nixlore.dev>
In-Reply-To: <271379.patch.fcab3fbd7127@nixpkgs.nixlore.dev>
References: <271379@nixpkgs.nixlore.dev> <271379.patch.fcab3fbd7127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271379#discussion_r1420831226
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/circt-llvm.nix b/pkgs/development/compilers/circt/circt-llvm.nix
> @@ -0,0 +1,50 @@
> [...]
> +    "-DLLVM_ENABLE_PROJECTS=mlir"
> +    "-DLLVM_TARGETS_TO_BUILD="
> +    "-DLLVM_INSTALL_UTILS=ON"
> +  ];
> +
> +  outputs = [ "out" "lib" "dev" ];
> +
> +  postInstall = ''

It would be nice to have some comments explaining why there operations are necessary. For example (I guess) `llvm-config` is moved to `$dev` to avoid circular dependency.

This leads to another question: since circt-llvm is only used for compiling circt, is it necessary to split circt-llvm into multiple outputs, which brings these messy `postInstall` patches?
