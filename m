From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Fri, 17 Jan 2025 09:03:23 +0000
Message-ID: <274052.rc1919778369@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1919778369
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,272 @@
> [...]
> +    services.pantalaimon-headless.instances.draupnir = lib.mkIf cfg.pantalaimon.enable (
> +      cfg.pantalaimon.options // { homeserver = cfg.homeserverUrl; }
> +    );
> +    services.draupnir.settings.homeserverUrl =
> +      if cfg.pantalaimon.enable then
> +        (
> +          with config.services.pantalaimon-headless.instances.draupnir;
> +          "http://${listenAddress}:${toString listenPort}/"

Does pantalaimon only listen on HTTP?
