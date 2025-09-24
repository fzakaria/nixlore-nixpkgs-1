From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Wed, 24 Sep 2025 12:18:35 +0000
Message-ID: <423867.rc2375594359@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2375594359
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +          ${cfg.package}/bin/sidekiq ${jobClassArgs} -c ${threads} -r ${cfg.package}
> +        '';
> +        serviceConfig = {
> +          Restart = "always";
> +          RestartSec = 20;
> +          LoadCredential = loadCredentials;
> +          EnvironmentFile = cfg.extraEnvFiles;
> +          WorkingDirectory = cfg.package;

```suggestion

```
already defined in `cfgService`.
