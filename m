From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Tue, 11 Mar 2025 09:24:02 +0000
Message-ID: <388902.rc1988781404@nixpkgs.nixlore.dev>
In-Reply-To: <388902.r2673441776@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.r2673441776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r1988781404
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

Might also want to clarify that it does not apply to flashback, which is always X11. But it should hopefully still be compatible if one uses both, as `gnome-flashback` creates its own session files.
