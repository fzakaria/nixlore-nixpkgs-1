From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] virtualbox & virtualboxGuestAdditions: cleanup
Date: Thu, 25 Apr 2024 16:20:42 +0000
Message-ID: <303790.rc1579783268@nixpkgs.nixlore.dev>
In-Reply-To: <303790.rc1565845677@nixpkgs.nixlore.dev>
References: <303790@nixpkgs.nixlore.dev> <303790.rc1565845677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303790#discussion_r1579783268
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
> @@ -21,17 +19,21 @@ in stdenv.mkDerivation (finalAttrs: {
>  
>    env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types -Wno-error=implicit-function-declaration";
>  
> -  nativeBuildInputs = [ patchelf makeWrapper pkg-config which yasm ];
> -  buildInputs =  kernel.moduleBuildDependencies ++ [ libxslt libX11 libXext libXcursor
> -    glib nasm alsa-lib makeself pam libXmu libXrandr linuxHeaders openssl libpulseaudio xorg.xorgserver ];
> +  nativeBuildInputs = [ patchelf pkg-config which yasm makeself nasm xorg.xorgserver openssl linuxHeaders xz ] ++ kernel.moduleBuildDependencies;

Also `xorg.xorgserver` should probably be in `buildInputs` as it was before.
