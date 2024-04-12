From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: update to 19.0.0-unstable-2024-04-07
Date: Fri, 12 Apr 2024 14:23:38 +0000
Message-ID: <302489.rc1562626319@nixpkgs.nixlore.dev>
In-Reply-To: <302489.patch.e9c656afe4cf@nixpkgs.nixlore.dev>
References: <302489@nixpkgs.nixlore.dev> <302489.patch.e9c656afe4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302489#discussion_r1562626319
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/git/compiler-rt/default.nix b/pkgs/development/compilers/llvm/git/compiler-rt/default.nix
> @@ -81,6 +81,8 @@ stdenv.mkDerivation {
>      # `COMPILER_RT_DEFAULT_TARGET_ONLY` does not apply to Darwin:
>      # https://github.com/llvm/llvm-project/blob/27ef42bec80b6c010b7b3729ed0528619521a690/compiler-rt/cmake/base-config-ix.cmake#L153
>      "-DCOMPILER_RT_ENABLE_IOS=OFF"
> +  ] ++ lib.optionalString (lib.versionAtLeast version "19" && stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [

```suggestion
  ] ++ lib.optionals (lib.versionAtLeast version "19" && stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
```
