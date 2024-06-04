From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-x11: minor cleanups, don't require gtk2 input when it is disabled
Date: Tue, 04 Jun 2024 14:44:22 +0000
Message-ID: <317187.rc1626148589@nixpkgs.nixlore.dev>
In-Reply-To: <317187.patch.068dda7325ad@nixpkgs.nixlore.dev>
References: <317187@nixpkgs.nixlore.dev> <317187.patch.068dda7325ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317187#discussion_r1626148589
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
> +    ++ lib.optionals withGtk2 [ gtk2 ]

I think this breaks `nvidia-settings` < [525.53](https://github.com/NVIDIA/nvidia-settings/commit/76b10f1b028cdccfa1b524955d9b8ca719c206c6#diff-3e2513390df543315686d7c85bd901ca9256268970032298815d2f893a9f0685), which is still included with the `legacy_470` nvidia driver. Before that version gtk2 was mandatory for the build.

It could be fixed by changing the default attribute to:
```nix
, withGtk2 ? lib.versionOlder nvidia_x11.settingsVersion "525.53"
```
