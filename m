From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/niri: init module
Date: Sat, 19 Oct 2024 22:11:03 +0000
Message-ID: <348193.rc1807489223@nixpkgs.nixlore.dev>
In-Reply-To: <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
References: <348193@nixpkgs.nixlore.dev> <348193.patch.942b12cabae1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348193#discussion_r1807489223
X-GitHub-Login: sodiboo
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

Does this work? As far as i can tell, this service definition is supposed to be `After=plasma-core.target`, but that won't exist unless KDE plasma is enabled. Does this work if KDE plasma is disabled, and the target is missing? Does this work if KDE plasma is enabled, and the target is present but not started when you open a niri session? Does this interfere with the polkit agent on a KDE plasma session, if this module is enabled as well? (the last one seems like obviously no because `wantedBy` shouldn't prevent it from being started in kde)

This seems otherwise okay, if the answers to above questions are all "it works fine".
