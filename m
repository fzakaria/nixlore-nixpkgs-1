From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelshark: 2.2.1 -> 2.3.1
Date: Sun, 26 May 2024 12:38:16 +0000
Message-ID: <290920.rc1615183361@nixpkgs.nixlore.dev>
In-Reply-To: <290920.rc1615148520@nixpkgs.nixlore.dev>
References: <290920@nixpkgs.nixlore.dev> <290920.rc1615148520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290920#discussion_r1615183361
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trace-cmd/kernelshark.nix b/pkgs/os-specific/linux/trace-cmd/kernelshark.nix
> @@ -1,22 +1,22 @@
> [...]
>  
>    outputs = [ "out" ];
>  
> -  nativeBuildInputs = [ pkg-config cmake ];
> +  nativeBuildInputs = [ pkg-config cmake wrapQtAppsHook ];
>  
> -  buildInputs = [ qtbase json_c mesa_glu freeglut libtraceevent libtracefs trace-cmd ];
> +  buildInputs = [ qtbase qtscxml json_c mesa_glu freeglut libtraceevent libtracefs trace-cmd ];

When you add `qtwayland`, `wrapQtAppsHook` will just add it to `QT_PLUGIN_PATH` so that Qt can load it at runtime.

https://github.com/NixOS/nixpkgs/blob/bfb7a882678e518398ce9a31a881538679f6f092/nixos/modules/config/qt.nix doesn't have any mention of `wayland` :O

This also makes the app work better on systems that are not NixOS :D
