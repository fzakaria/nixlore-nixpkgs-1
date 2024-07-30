From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Tue, 30 Jul 2024 16:21:59 +0000
Message-ID: <328247.rc1697243726@nixpkgs.nixlore.dev>
In-Reply-To: <328247.rc1695332995@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.rc1695332995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1697243726
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/triton/default.nix b/pkgs/development/python-modules/triton/default.nix
> @@ -1,106 +1,56 @@
> [...]
>        substituteInPlace unittest/CMakeLists.txt \
> -        --replace "include (\''${CMAKE_CURRENT_SOURCE_DIR}/googletest.cmake)" ""\
> -        --replace "include(GoogleTest)" "find_package(GTest REQUIRED)"
> -
> -      cat << \EOF >> python/triton/common/build.py
> -      def libcuda_dirs():
> -          return [ "${addDriverRunpath.driverLink}/lib" ]
> -      EOF

I wasn't exactly right:

- `tester-compileCuda` fails regardless of cuda because there's no 3.12 support in their jit thingy (dynamo)
- `tester-cudaAvailable` succeeds regardless of whether triton supports cuda

We need a separate runtime test for triton (and we'd need it to fail at the current commit)...
