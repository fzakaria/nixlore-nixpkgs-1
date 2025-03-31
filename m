From: "mildsunrise" <mildsunrise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Mon, 31 Mar 2025 02:11:56 +0000
Message-ID: <320432.rc2020338028@nixpkgs.nixlore.dev>
In-Reply-To: <320432.rc2020312946@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev> <320432.rc2020312946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#discussion_r2020338028
X-GitHub-Login: mildsunrise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -24,6 +24,7 @@
>  let
>    inherit (lib) optionals optional optionalString concatStringsSep;
>    inherit (darwin.apple_sdk.frameworks) Security;
> +  useLLVM = stdenv.targetPlatform.useLLVM or false;

yes, that's what I'm saying. in the setup above, because `pkgsLLVM.buildPackages.stdenv.targetPlatform.useLLVM` evaluates to true, the tweaks are enabled when it looks like they shouldn't (because you are building binaries for a gcc-based platform so you should be using libgcc rather than libunwind, even if the target is LLVM). is my reasoning correct?
