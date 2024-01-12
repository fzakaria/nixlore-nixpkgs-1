From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add MLIR package to llvm 17
Date: Fri, 12 Jan 2024 23:24:15 +0000
Message-ID: <280572.rc1451024114@nixpkgs.nixlore.dev>
In-Reply-To: <280572.rc1450945528@nixpkgs.nixlore.dev>
References: <280572@nixpkgs.nixlore.dev> <280572.rc1450945528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280572#discussion_r1451024114
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/mlir/default.nix b/pkgs/development/compilers/llvm/17/mlir/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake ninja ];
> +  buildInputs = [ libllvm libxml2 ];
> +
> +  ninjaFlags = [ "-v " ];
> +  cmakeFlags = [
> +    "-DLLVM_BUILD_TOOLS=ON"

I think they mean `(lib.cmakeBool "LLVM_BUILD_TOOLS" true)` instead of `"-DLLVM_BUILD_TOOLS=ON"`.
