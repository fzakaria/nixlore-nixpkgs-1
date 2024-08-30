From: "smaximov" <smaximov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2ray: pass the config to the service as a credential
Date: Fri, 30 Aug 2024 13:45:56 +0000
Message-ID: <338404.rc1738705680@nixpkgs.nixlore.dev>
In-Reply-To: <338404.patch.21cb7e30a509@nixpkgs.nixlore.dev>
References: <338404@nixpkgs.nixlore.dev> <338404.patch.21cb7e30a509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338404#discussion_r1738705680
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2ray.nix b/nixos/modules/services/networking/v2ray.nix
> @@ -56,35 +61,49 @@ with lib;
> [...]
> +      ];
> +
> +      environment.etc."v2ray/config.json".source = configFile;
> +
> +      systemd.packages = [ cfg.package ];
> +
> +      systemd.services.v2ray = {
> +        restartTriggers = [ config.environment.etc."v2ray/config.json".source ];

Not sure if it's doing anything when the config is specified as a static path: `services.v2ray.configFile = "/path/to/config.json"` (and not a path generated with `pkgs.writeTextFile`)
