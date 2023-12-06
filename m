From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {wlroots_0_17, tinywl, dwl, waybox, wio}: update
Date: Wed, 06 Dec 2023 03:36:39 +0000
Message-ID: <269359.rc1416614127@nixpkgs.nixlore.dev>
In-Reply-To: <269359.patch.74cff0aa8d4b@nixpkgs.nixlore.dev>
References: <269359@nixpkgs.nixlore.dev> <269359.patch.74cff0aa8d4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269359#discussion_r1416614127
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
> @@ -51,20 +22,11 @@ wlroots.overrideAttrs
> [...]
> -      ]);
> +    patches = lib.optionals enableNvidiaPatches [
> +      "${hyprland.src}/nix/patches/wlroots-nvidia.patch"
> +    ];
>  
> -    # don't need old.postPatch for hwdata's path in wlroots 0.16
>      postPatch = lib.optionalString enableNvidiaPatches ''
>        substituteInPlace render/gles2/renderer.c --replace "glFlush();" "glFinish();"

I am not a fan of editing C code. It is better to use a patch file.
