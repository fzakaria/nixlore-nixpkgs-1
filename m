From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages: llvmPackages_19 -> llvmPackages_21
Date: Fri, 05 Sep 2025 20:01:54 +0000
Message-ID: <407738.rc2325939039@nixpkgs.nixlore.dev>
In-Reply-To: <407738.rc2325867614@nixpkgs.nixlore.dev>
References: <407738@nixpkgs.nixlore.dev> <407738.rc2325867614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407738#discussion_r2325939039
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5633,7 +5633,8 @@ with pkgs;
>    wrapRustc = rustc-unwrapped: wrapRustcWith { inherit rustc-unwrapped; };
>  
>    rust_1_89 = callPackage ../development/compilers/rust/1_89.nix {
> -    llvm_20 = llvmPackages_20.libllvm;
> +    llvm = llvmPackages_20.libllvm;
> +    llvmPackages = llvmPackages_20;

Because it wasn’t there in the previous version, and it pins an old version of LLVM, and the commit description is “rust: track latest LLVM to simplify version bumps”?
