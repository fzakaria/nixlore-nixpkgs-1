From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 27 Jan 2024 22:08:52 +0000
Message-ID: <274052.rc1468667522@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1847301366@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1847301366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1468667522
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,267 @@
> [...]
> +        homeserver = cfg.homeserverUrl;
> +      } // cfg.pantalaimon.options;
> +
> +    systemd.services.draupnir = {
> +      description = "Draupnir - a moderation tool for Matrix";
> +      requires = [] ++ optionals (cfg.pantalaimon.enable) [
> +        "pantalaimon-draupnir.service"
> +      ];

```suggestion
      requires = optionals (cfg.pantalaimon.enable) [
        "pantalaimon-draupnir.service"
      ];
```
`lib.optional` will always return a list.
