From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: fix cross compiling
Date: Sun, 05 Jan 2025 12:17:49 +0000
Message-ID: <370992.rc1903259114@nixpkgs.nixlore.dev>
In-Reply-To: <370992.patch.1c88edbc9ea3@nixpkgs.nixlore.dev>
References: <370992@nixpkgs.nixlore.dev> <370992.patch.1c88edbc9ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370992#discussion_r1903259114
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
> @@ -64,33 +68,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        -e '/test.lua/s,= .*,= true,' \
> +        -e '/ldl/s,$cc,${buildPackages.stdenv.cc.targetPrefix}cc,' \
> +        -e 's/cc = .*/cc = ${buildPackages.stdenv.cc.targetPrefix}cc/g'
> +      sed -i scripts/compiler/gcc.lua \
> +        -e '/cxx_/s,$cc,${buildPackages.stdenv.cc.targetPrefix}cc,'
>      ''
>      + lib.optionalString stdenv.hostPlatform.isDarwin (
> -      # This package uses the program clang for C and C++ files. The language

this comment shouldn't be deleted and the change breaks the build according to the comment. as all the `clang++` are reverted to cc. which is the whole reason for the substitution.

I think you can just use `c++` rather than `clang++`.
