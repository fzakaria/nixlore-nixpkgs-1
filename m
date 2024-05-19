From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openbsd: init at 7.5
Date: Sun, 19 May 2024 15:08:22 +0000
Message-ID: <311836.rc1606051316@nixpkgs.nixlore.dev>
In-Reply-To: <311836.patch.0c6d2eee3c9e@nixpkgs.nixlore.dev>
References: <311836@nixpkgs.nixlore.dev> <311836.patch.0c6d2eee3c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311836#discussion_r1606051316
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/default.nix b/pkgs/development/compilers/llvm/18/default.nix
> @@ -396,7 +396,12 @@ in let
>      # so: we use the clang from this LLVM package set instead of the regular
>      # stdenv's compiler.
>      libcxx = callPackage ../common/libcxx {
> -      patches = lib.optionals (stdenv.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "10.13") [
> +      patches = [
> +        (fetchpatch {
> +          url = "https://github.com/llvm/llvm-project/commit/24ef89b6a3c2513221dc2e154642ce379cd701f6.patch";

Similarly I think this should be https://github.com/llvm/llvm-project/commit/1118c2e05e67a36ed8ca250524525cdb66a55256.
