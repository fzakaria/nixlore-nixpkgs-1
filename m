From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Mon, 22 Jan 2024 15:38:07 +0000
Message-ID: <274052.rc1462043099@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441199265@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441199265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1462043099
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,250 @@
> [...]
> +      {
> +        homeserver = cfg.homeserverUrl;
> +      } // cfg.pantalaimon.options;
> +
> +    systemd.services.draupnir = {
> +      description = "Draupnir - a moderation tool for Matrix";
> +      wants = [ "network-online.target" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon-draupnir.service" ];
> +      after = [ "network-online.target" "matrix-synapse.service" ] ++ optionals (cfg.pantalaimon.enable) [ "pantalaimon-draupnir.service" ];

If the configuration depends on pantalaimon.
