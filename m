From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sun, 20 Oct 2024 00:23:33 +0000
Message-ID: <348193.rc1807529284@nixpkgs.nixlore.dev>
In-Reply-To: <348193.rc1807489223@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.rc1807489223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807529284
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
> @@ -0,0 +1,76 @@
> [...]
> +        };
> +      }
> +
> +      (lib.mkIf cfg.polkitAgent.enable {
> +        systemd = {
> +          packages = [ pkgs.libsForQt5.polkit-kde-agent ];
> +          user.services.plasma-polkit-agent = {
> +            wantedBy = [ "niri.service" ];

> Does this work?

Seems to

> Does this work if KDE plasma is disabled, and the target is missing?

Yes

> Does this work if KDE plasma is enabled, and the target is present but not started when you open a niri session?

It should

> Does this interfere with the polkit agent on a KDE plasma session, if this module is enabled as well? 

No
