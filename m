From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}: use common openmp
Date: Fri, 12 Apr 2024 07:44:53 +0000
Message-ID: <303448.rc1562162689@nixpkgs.nixlore.dev>
In-Reply-To: <303448.patch.8c71431f1414@nixpkgs.nixlore.dev>
References: <303448@nixpkgs.nixlore.dev> <303448.patch.8c71431f1414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303448#discussion_r1562162689
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
> @@ -71,4 +77,10 @@ stdenv.mkDerivation rec {
> [...]
> -}
> +} // (if lib.versionAtLeast release_version "14" then {
> +  doCheck = false;
> +  checkTarget = "check-openmp";
> +  preCheck = ''
> +    patchShebangs ../tools/archer/tests/deflake.bash
> +  '';
> +} else {}))

```suggestion
} // (lib.optionalAttrs (lib.versionAtLeast release_version "14") {
  doCheck = false;
  checkTarget = "check-openmp";
  preCheck = ''
    patchShebangs ../tools/archer/tests/deflake.bash
  '';
}))
```
