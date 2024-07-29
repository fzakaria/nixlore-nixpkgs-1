From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.triton*: 2.1.0 -> 3.0.0
Date: Mon, 29 Jul 2024 23:46:23 +0000
Message-ID: <328247.rc1696100365@nixpkgs.nixlore.dev>
In-Reply-To: <328247.rc1695332995@nixpkgs.nixlore.dev>
References: <328247@nixpkgs.nixlore.dev> <328247.rc1695332995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328247#discussion_r1696100365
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

But this is going to fail without updating the libcuda discovery logic. Maybe https://github.com/NixOS/nixpkgs/pull/292996/files#diff-12d5872269fe05b4b44d02433ddaf5804f72b72ccda1c3b488d50684ba3cf889R106-R107 is still applicable, otherwise one just has to grep the upstream source for mentions of libcuda
