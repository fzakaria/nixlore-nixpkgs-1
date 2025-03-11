From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Tue, 11 Mar 2025 09:02:38 +0000
Message-ID: <388902.rc1988739203@nixpkgs.nixlore.dev>
In-Reply-To: <388902.r2673441776@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.r2673441776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r1988739203
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -189,6 +189,12 @@ in
>            '';
>          };
>        };
> +
> +      waylandOnly = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;
> +        description = "Whether to exclusively use the Wayland session.";

Maybe we should manage expectations that this will still keep X11 dependencies in most packages?
