From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kde-rounded-corners: support on Plasma 6
Date: Tue, 21 May 2024 00:36:42 +0000
Message-ID: <312109.rc1607435568@nixpkgs.nixlore.dev>
In-Reply-To: <312109.rc1607216371@nixpkgs.nixlore.dev>
References: <312109@nixpkgs.nixlore.dev> <312109.rc1607216371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312109#discussion_r1607435568
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix b/pkgs/data/themes/kwin-decorations/kde-rounded-corners/default.nix
> @@ -21,18 +22,13 @@ stdenv.mkDerivation rec {
> [...]
> -  postConfigure = ''
> -    substituteInPlace cmake_install.cmake \
> -      --replace "${kdelibs4support}" "$out"
> -  '';
> -
> -  nativeBuildInputs = [ cmake extra-cmake-modules wrapQtAppsHook ];
> -  buildInputs = [ kwin kdelibs4support libepoxy libxcb ];
> +  nativeBuildInputs = [ cmake qtbase kcmutils extra-cmake-modules wrapQtAppsHook ];

@SuperSandro2000 done
