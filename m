From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hdf4: modernize, fix cross
Date: Mon, 14 Oct 2024 19:34:54 +0000
Message-ID: <348334.rc1799988157@nixpkgs.nixlore.dev>
In-Reply-To: <348334.patch.c446f2bc4d6f@nixpkgs.nixlore.dev>
References: <348334@nixpkgs.nixlore.dev> <348334.patch.c446f2bc4d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348334#discussion_r1799988157
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf4/default.nix b/pkgs/tools/misc/hdf4/default.nix
> @@ -1,99 +1,114 @@
> [...]
> -    "-DBUILD_SHARED_LIBS=ON"
> -    "-DHDF4_BUILD_TOOLS=ON"
> -    "-DHDF4_BUILD_UTILS=ON"
> -    "-DHDF4_BUILD_WITH_INSTALL_NAME=OFF"
> -    "-DHDF4_ENABLE_JPEG_LIB_SUPPORT=ON"
> -    "-DHDF4_ENABLE_NETCDF=${if netcdfSupport then "ON" else "OFF"}"
> -    "-DHDF4_ENABLE_Z_LIB_SUPPORT=ON"
> -    "-DJPEG_DIR=${libjpeg}"

It turns out `JPEG_DIR` no longer does anything, so I removed it. Maybe the library detection got better.
