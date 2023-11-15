From: "gesperon" <gesperon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] universal-android-debloater: unstable-2023-04-10
Date: Wed, 15 Nov 2023 23:18:27 +0000
Message-ID: <267729.rc1394970369@nixpkgs.nixlore.dev>
In-Reply-To: <267729.rc1394955555@nixpkgs.nixlore.dev>
References: <267729@nixpkgs.nixlore.dev> <267729.rc1394955555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267729#discussion_r1394970369
X-GitHub-Login: gesperon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/universal-android-debloater/default.nix b/pkgs/misc/universal-android-debloater/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    libglvnd
> +    xorg.libX11
> +    xorg.libXcursor
> +    xorg.libXi
> +    xorg.libXrandr
> +  ];
> +
> +  doCheck = false;

 tests would fail with:
```
...
 /build/cargo-vendor-dir/expat-sys-2.1.6/expat/tests/runtests.c:1419:40: warning: ISO C++ forbids converting a string constant to 'char*' [-Wwrite-strings]
   1419 |     TCase *tc_namespace = tcase_create("XML namespaces");
        |                                        ^~~~~~~~~~~~~~~~
  CMake Error at cmake_install.cmake:52 (file):
    file cannot create directory: /var/empty/local/lib.  Maybe need
    administrative privileges.
```
