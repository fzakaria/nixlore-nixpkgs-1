From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 27 Mar 2024 23:34:37 +0000
Message-ID: <274052.rc1542152541@nixpkgs.nixlore.dev>
In-Reply-To: <274052@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1542152541
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,272 @@
> [...]
> +            readOnly = cfg.pantalaimon.enable;
> +            description = ''
> +              Base URL of the Matrix homeserver, that provides the Client-Server API.
> +
> +              If `services.draupnir.pantalaimon.enable` is `true`, this option will become read only. Configure `services.draupnir.pantalaimon.options.homeserver` instead in that case.
> +              The listen address of `pantalaimon` will then become the `homeserverUrl` of `draupnir`.
> +            '';
> +          };

I wonder if we could do the following to leave the default unset, when pantalaimon is enabled. Also making it read only is too much.

```suggestion
          homeserverUrl = lib.mkOption {
            type = lib.types.str;
            defaultText = ''
              URI to the pantalaimon instance, if configured. Else unset.
            '';
            description = ''
              Base URL of the Matrix homeserver, that provides the Client-Server API.

              If `services.draupnir.pantalaimon.enable` is `true`, this option will become read only. Configure `services.draupnir.pantalaimon.options.homeserver` instead in that case.
              The listen address of `pantalaimon` will then become the `homeserverUrl` of `draupnir`.
            '';
          } // lib.optionalAttrs cfg.pantalaimon.enable {
            default = "http://${config.services.pantalaimon-headless.instances."draupnir".listenAddress}:${toString config.services.pantalaimon-headless.instances."draupnir".listenPort}/";
          };
```
