From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_13.compiler-rt-libc: fix python3 setuptools dependency
Date: Sun, 14 Jul 2024 08:44:20 +0000
Message-ID: <327038.c2227268388@nixpkgs.nixlore.dev>
In-Reply-To: <327038@nixpkgs.nixlore.dev>
References: <327038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327038#issuecomment-2227268388
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Since the PR's patch won't work, I'm trying to figure out where to put this. merge_archives.py was dropped in v15, seems mostly unused in v14, and needs the following patch there and in v13:~~ edit: fixed.

```nix
+ lib.optionalString (lib.versionOlder release_version "15") ''
    # https://github.com/llvm/llvm-project/blob/llvmorg-14.0.6/libcxx/utils/merge_archives.py dropped in v15
    substituteInPlace libcxx/utils/merge_archives.py \
      --replace-fail 'import distutils.spawn' 'from shutil import which as find_executable' \
      --replace-fail distutils.spawn. ""
  '' +
```

Original source: https://github.com/llvm/llvm-project/blob/llvmorg-14.0.6/libcxx/utils/merge_archives.py

- pkgs/development/compilers/llvm/common/libcxx/default.nix: doesn't appear to be the right place
- pkgs/development/compilers/llvm/common/compiler-rt/default.nix: doesn't appear to have `libcxx`

`nix-build -A llvmPackages_13.compiler-rt-libc` is how I'm testing.

cc @RossComputerGuy
