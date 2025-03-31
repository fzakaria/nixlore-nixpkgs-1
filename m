From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Mon, 31 Mar 2025 01:18:44 +0000
Message-ID: <320432.rc2020315334@nixpkgs.nixlore.dev>
In-Reply-To: <320432.rc2020312946@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev> <320432.rc2020312946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#discussion_r2020315334
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -24,6 +24,7 @@
>  let
>    inherit (lib) optionals optional optionalString concatStringsSep;
>    inherit (darwin.apple_sdk.frameworks) Security;
> +  useLLVM = stdenv.targetPlatform.useLLVM or false;

`pkgsLLVM.buildPackages.stdenv.targetPlatform.useLLVM` evaluates to true while `pkgsLLVM.buildPackages.stdenv.hostPlatform.useLLVM` evaluates to false.
