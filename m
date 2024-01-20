From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 20 Jan 2024 16:19:30 +0000
Message-ID: <274052.rc1460529342@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1441199265@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1441199265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1460529342
X-GitHub-Login: TheArcaneBrony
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

Is it a reasonable compromise to `Requires=pantalaimon-draupnir.service`? Draupnir will not start correctly if pantalaimon is enabled but not running.
