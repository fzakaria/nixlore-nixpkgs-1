From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sun, 21 Jul 2024 21:14:52 +0000
Message-ID: <274052.rc1685813150@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r2190360539@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r2190360539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1685813150
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,260 @@
> [...]
> +            Encryption support should only be enabled if you require an encrypted management room or use Draupnir in encrypted rooms.'' ]
> +
> +      # - Deprecated options
> +      ++ lib.optionals (cfg.settings ? verboseLogging && cfg.settings.verboseLogging) [ "Verbose logging in Draupnir is deprecated and may be removed in a future version." ]
> +    ;
> +
> +    services.pantalaimon-headless.instances."draupnir" = lib.mkIf cfg.pantalaimon.enable (cfg.pantalaimon.options);
> +    services.draupnir.settings.homeserverUrl = lib.mkIf cfg.pantalaimon.enable ("http://${config.services.pantalaimon-headless.instances."draupnir".listenAddress}:${toString config.services.pantalaimon-headless.instances."draupnir".listenPort}/");

```suggestion
    services.draupnir.settings.homeserverUrl = lib.mkIf cfg.pantalaimon.enable (with config.services.pantalaimon-headless.instances.draupnir; http://${listenAddress}:${toString listenPort}/");
```
