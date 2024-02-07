From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Wed, 07 Feb 2024 12:41:15 +0000
Message-ID: <274052.rc1481414162@nixpkgs.nixlore.dev>
In-Reply-To: <274052.r1867712496@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.r1867712496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1481414162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,205 @@
> [...]
> +    systemd.services.draupnir = {
> +      description = "Draupnir - a moderation tool for Matrix";
> +      requires = optionals (cfg.pantalaimon.enable) [
> +        "pantalaimon-draupnir.service"
> +      ];
> +      wants = [
> +        "network-online.target"
> +      ];

```suggestion
      wants = [
        "network-online.target"
        "matrix-synapse.service"
        "conduit.service"
      ];
```

You have to `want` those units, for `after` to work properly. Also, what about `dendrite.service`?
