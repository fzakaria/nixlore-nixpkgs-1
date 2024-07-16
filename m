From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13.compiler-rt-libc: fix python3 setuptools dependency
Date: Tue, 16 Jul 2024 11:47:49 +0000
Message-ID: <327038.rc1679250059@nixpkgs.nixlore.dev>
In-Reply-To: <327038.patch.37ba8970e7c7@nixpkgs.nixlore.dev>
References: <327038@nixpkgs.nixlore.dev> <327038.patch.37ba8970e7c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327038#discussion_r1679250059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -149,7 +149,13 @@ stdenv.mkDerivation ({
> [...]
>        --replace "#include <assert.h>" ""
> -  ''));
> +  '')) + lib.optionalString (lib.versionAtLeast release_version "13" && lib.versionOlder release_version "14") ''
> +    # https://github.com/llvm/llvm-project/blob/llvmorg-14.0.6/libcxx/utils/merge_archives.py
> +    # Seems to only be used in v13 though it's present in v12 and v14, and dropped in v15.
> +    substituteInPlace ../libcxx/utils/merge_archives.py \
> +      --replace-fail 'import distutils.spawn' 'from shutil import which as find_executable' \
> +      --replace-fail distutils.spawn. ""

```suggestion
      --replace-fail "import distutils.spawn" "from shutil import which as find_executable" \
      --replace-fail "distutils.spawn." ""
```
