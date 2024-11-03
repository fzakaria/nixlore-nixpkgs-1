From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin stdenv fixes needed for llvm_19
Date: Sun, 03 Nov 2024 01:37:48 +0000
Message-ID: <353229.rc1826885093@nixpkgs.nixlore.dev>
In-Reply-To: <353229.patch.fa8ce61acd0d@nixpkgs.nixlore.dev>
References: <353229@nixpkgs.nixlore.dev> <353229.patch.fa8ce61acd0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353229#discussion_r1826885093
X-GitHub-Login: emilazy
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

Might be nice to have a comment about the unsupported option it tries to pass so that we know to drop this when e.g. we get an `rcodesign`‐based thing that can do it correctly.
