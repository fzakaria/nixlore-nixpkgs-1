From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Tue, 19 Mar 2024 19:05:01 +0000
Message-ID: <290495.rc1530941689@nixpkgs.nixlore.dev>
In-Reply-To: <290495.rc1530808587@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.rc1530808587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1530941689
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +    in {
> +      requires = [ "docker.service" ];
> +      after = [ "docker.service" ];
> +      partOf = [ "docker.service" ];
> +      description = "Pterodactyl Wings Daemon";
> +      serviceConfig = {
> +        WorkingDirectory = "/etc/pterodactyl";
> +        LimitNOFILE = 4096;

This was taken from the linked systemd service settings, but on second thought it's unnecessary.
