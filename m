From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-x11: minor cleanups, don't require gtk2 input when it is disabled
Date: Thu, 06 Jun 2024 13:06:46 +0000
Message-ID: <317187.rc1629503185@nixpkgs.nixlore.dev>
In-Reply-To: <317187.rc1626148589@nixpkgs.nixlore.dev>
References: <317187@nixpkgs.nixlore.dev> <317187.rc1626148589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317187#discussion_r1629503185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
> @@ -104,19 +116,17 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ pkg-config m4 addOpenGLRunpath ];
>  
> -  buildInputs = [ jansson libXv libXrandr libXext libXxf86vm libvdpau nvidia_x11 gtk2 dbus ]
> +  buildInputs = [ jansson libXv libXrandr libXext libXxf86vm libvdpau nvidia_x11 dbus ]
> +    ++ lib.optionals withGtk2 [ gtk2 ]

Good catch! My card is new enough that I didn't test the old version.
