From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gdm: add xorg option
Date: Mon, 24 Mar 2025 06:05:35 +0000
Message-ID: <388902.rc2009512929@nixpkgs.nixlore.dev>
In-Reply-To: <388902.rc2009344806@nixpkgs.nixlore.dev>
References: <388902@nixpkgs.nixlore.dev> <388902.rc2009344806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388902#discussion_r2009512929
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -179,12 +186,18 @@ in
>              pkgs.hicolor-icon-theme # empty icon theme as a base
>            ];
>          }
> -        // lib.optionalAttrs (xSessionWrapper != null) {
> +
> +        (lib.mkIf cfg.gdm.xorg {
> +          GDM_X_SERVER_EXTRA_ARGS = toString (lib.filter (arg: arg != "-terminate") cfg.xserverArgs);

This is not introduced by this PR
