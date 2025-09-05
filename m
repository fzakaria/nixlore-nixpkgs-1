From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] llvmPackages: llvmPackages_19 -> llvmPackages_21
Date: Fri, 05 Sep 2025 21:52:06 +0000
Message-ID: <407738.rc2326112165@nixpkgs.nixlore.dev>
In-Reply-To: <407738.rc2325867614@nixpkgs.nixlore.dev>
References: <407738@nixpkgs.nixlore.dev> <407738.rc2325867614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407738#discussion_r2326112165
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

I’m confused – if your intent wasn’t to have Rust track the latest LLVM for LLVM 21, then why did you make a commit with the title “rust: track latest LLVM to simplify version bumps” that [made Rust track the latest LLVM](https://github.com/NixOS/nixpkgs/commit/4fda000a019ee8c37da948c85dba706ec4aa4aca), in the LLVM 21 bump PR?

These pins appeared at some point during a rebase. I believe Rust always supports the latest LLVM, but if we want to keep Rust pinned to LLVM 20 then we shouldn’t have a commit talking about unpinning it in an LLVM 21 bump PR that doesn’t unpin it. What makes sense to me is dropping the pins here to accomplish the goal of the commit message, but I might be misunderstanding what the intent of the commit was?
