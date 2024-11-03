From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin stdenv fixes needed for llvm_19
Date: Sun, 03 Nov 2024 01:59:05 +0000
Message-ID: <353229.rc1826887305@nixpkgs.nixlore.dev>
In-Reply-To: <353229.rc1826885093@nixpkgs.nixlore.dev>
References: <353229@nixpkgs.nixlore.dev> <353229.rc1826885093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353229#discussion_r1826887305
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -188,6 +188,9 @@ stdenv.mkDerivation ({
>      substituteInPlace ../libcxx/utils/merge_archives.py \
>        --replace-fail "import distutils.spawn" "from shutil import which as find_executable" \
>        --replace-fail "distutils.spawn." ""
> +  '' + lib.optionalString (lib.versionAtLeast release_version "19") ''
> +    substituteInPlace cmake/Modules/AddCompilerRT.cmake \
> +      --replace-fail 'find_program(CODESIGN codesign)' ""

I would like to explore making Darwin `useLLVM` for the LLVM bootstrap after 25.05. If the linker is LLD, it won’t try to invoke `codesign`. In the interim, this is fine.
