From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimx: unstable -> 8.0
Date: Fri, 23 Aug 2024 13:22:11 +0000
Message-ID: <336754.rc1728967533@nixpkgs.nixlore.dev>
In-Reply-To: <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
References: <336754@nixpkgs.nixlore.dev> <336754.patch.2c6ed115122c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336754#discussion_r1728967533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gimx/default.nix b/pkgs/games/gimx/default.nix
> @@ -18,57 +21,31 @@ in stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ makeWrapper ];
> -  buildInputs = [
> -    curl libusb1 bluez libxml2 ncurses5 libmhash
> -    xorg.libX11 xorg.libXi xorg.libXext
> -  ];
> +  buildInputs = [ curl libusb1 bluez libxml2 ncurses5 libmhash xorg.libX11 xorg.libXi ];
> +  patches = [ ./conf.patch gimx-patch ];
> +  makeFlags = [ "build-core" ];

Please do not crampg things so close together. Some extra new lines make diffs smaller and way easier to read.
