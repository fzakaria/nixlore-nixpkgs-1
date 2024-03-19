From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Tue, 19 Mar 2024 18:40:58 +0000
Message-ID: <290495.rc1530909452@nixpkgs.nixlore.dev>
In-Reply-To: <290495.rc1530803367@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.rc1530803367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1530909452
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +            root_directory = mkOption {
> +              type = path;
> +              default = "/var/lib/pterodactyl";
> +              description = "Root directory where daemon data is stored.";
> +            };
> +            log_directory = mkOption {
> +              type = path;
> +              default = "/var/log/pterodactyl";

The daemon also logs to stdout, and so journald captures the output. I didn't see a way to disable file logging, so I left the option.
