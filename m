From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.llvm-ffi: pin to 20.*
Date: Fri, 11 Jul 2025 08:42:42 +0000
Message-ID: <424175.rc2200092266@nixpkgs.nixlore.dev>
In-Reply-To: <424175.patch.7a074ae5e719@nixpkgs.nixlore.dev>
References: <424175@nixpkgs.nixlore.dev> <424175.patch.7a074ae5e719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424175#discussion_r2200092266
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -505,11 +505,22 @@ builtins.intersectAttrs super {
> [...]
> +    lib.warnIf (pkgs ? "llvmPackages_${toString nextLlvmVersion}")
> +      # This package can be updated by changing the version constraint in
> +      # configuration-hackage2nix/main.yaml and regenerating the haskellPackages set.
> +      "haskellPackages.llvm-ffi: LLVM ${toString nextLlvmVersion} is available in Nixpkgs, consider updating."
> +      addBuildDepends
> +      [
> +        pkgs."llvmPackages_${toString latestLlvmVersion}".llvm.lib
> +        pkgs."llvmPackages_${toString latestLlvmVersion}".llvm.dev

Eval still fails because of this, I think:

```suggestion
        pkgs."llvmPackages_${toString matchingLlvmVersion}".llvm.lib
        pkgs."llvmPackages_${toString matchingLlvmVersion}".llvm.dev
```
