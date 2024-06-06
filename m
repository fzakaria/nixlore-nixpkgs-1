From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-x11: minor cleanups, don't require gtk2 input when it is disabled
Date: Thu, 06 Jun 2024 13:35:12 +0000
Message-ID: <317187.rc1629551409@nixpkgs.nixlore.dev>
In-Reply-To: <317187.patch.068dda7325ad@nixpkgs.nixlore.dev>
References: <317187@nixpkgs.nixlore.dev> <317187.patch.068dda7325ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317187#discussion_r1629551409
X-GitHub-Login: Kiskae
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
> +    ++ lib.optionals (withGtk2 || lib.versionOlder nvidia_x11.settingsVersion "525.53") [ gtk2 ]
>      ++ lib.optionals withGtk3 [ gtk3 librsvg wrapGAppsHook3 ];

If we're fixing this package anyway then `wrapGAppsHook3` belongs in `nativeBuildInputs`. otherwise it looks good to me
