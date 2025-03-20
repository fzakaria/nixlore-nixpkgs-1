From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] llvmPackages_{12,13,14,15,16,17,18,19,20,git}.llvm: refactor
Date: Thu, 20 Mar 2025 00:46:21 +0000
Message-ID: <389873.rc2004559988@nixpkgs.nixlore.dev>
In-Reply-To: <389873.rc2003584604@nixpkgs.nixlore.dev>
References: <389873@nixpkgs.nixlore.dev> <389873.rc2003584604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389873#discussion_r2004559988
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -279,9 +249,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  if finalAttrs.finalPackage.doCheck && !isDarwinBootstrap then
> +    # Note that we _explicitly_ ask for a python interpreter for our host
> +    # platform here; the splicing that would ordinarily take care of this for
> +    # us does not seem to work once we use `withPackages`.
> +    let
> +      checkDeps = ps: [ ps.psutil ];
> +    in pkgsBuildBuild.targetPackages.python3.withPackages checkDeps
> +  else python3)

Done
