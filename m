From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] draupnir: init at 2.0.0
Date: Sat, 04 May 2024 19:08:38 +0000
Message-ID: <274052.rc1590090897@nixpkgs.nixlore.dev>
In-Reply-To: <274052.rc1542135558@nixpkgs.nixlore.dev>
References: <274052@nixpkgs.nixlore.dev> <274052.rc1542135558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274052#discussion_r1590090897
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/draupnir.nix b/nixos/modules/services/matrix/draupnir.nix
> @@ -0,0 +1,272 @@
> [...]
> +
> +          #region Base settings
> +          homeserverUrl = lib.mkOption {
> +            type = lib.types.str;
> +            default = if cfg.pantalaimon.enable
> +              then "http://${config.services.pantalaimon-headless.instances."draupnir".listenAddress}:${toString config.services.pantalaimon-headless.instances."draupnir".listenPort}/"
> +              else "https://matrix.org";
> +            readOnly = cfg.pantalaimon.enable;

`pantalaimon.options.homeserver`?
```nix
    pantalaimon = {
      enable = true;
      username = "draupnir";
      passwordFile = "/path/here";
      options = {
        homeserver = "http://localhost:8008";
        ssl = false;
      };
    };
```
