From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amoeba: fix build
Date: Sat, 02 Dec 2023 03:50:50 +0000
Message-ID: <271580.rc1412716086@nixpkgs.nixlore.dev>
In-Reply-To: <271580.patch.853e3d5a36a0@nixpkgs.nixlore.dev>
References: <271580@nixpkgs.nixlore.dev> <271580.patch.853e3d5a36a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271580#discussion_r1412716086
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/amoeba/default.nix b/pkgs/games/amoeba/default.nix
> @@ -22,12 +22,12 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ alsa-lib expat freetype gtk2 libvorbis libGLU xorg.libXxf86vm ];
> +  buildInputs = [ alsa-lib expat freetype gtk3 libvorbis libGLU xorg.libXxf86vm ];
>  
>    installPhase = ''
>      mkdir -p $out/bin $out/share/man/man1/

It's time to use installManPage from installShellFiles
