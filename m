From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Mon, 01 Apr 2024 04:42:51 +0000
Message-ID: <290495.rc1545955930@nixpkgs.nixlore.dev>
In-Reply-To: <290495.rc1530803367@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.rc1530803367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1545955930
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

I think that would end up double-logging because it would duplicate the stdout logging. The daemon also logs to arbitrary files in the directory, which I'm not sure how to redirect.
