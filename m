From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterodactyl-wings and nixos/pterodactyl-wings: init at 1.11.8
Date: Tue, 19 Mar 2024 18:44:37 +0000
Message-ID: <290495.rc1530914067@nixpkgs.nixlore.dev>
In-Reply-To: <290495.rc1530805586@nixpkgs.nixlore.dev>
References: <290495@nixpkgs.nixlore.dev> <290495.rc1530805586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290495#discussion_r1530914067
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/pterodactyl-wings.nix b/nixos/modules/services/games/pterodactyl-wings.nix
> @@ -0,0 +1,214 @@
> [...]
> +              interface = mkOption {
> +                type = str;
> +                default = "172.18.0.1";
> +                description = "The interface that should be used to create the network. Must not conflict with any other interfaces in use by Docker or on the system.";
> +              };
> +              dns = mkOption {
> +                type = listOf str;
> +                default = [ "1.1.1.1" "1.0.0.1" ];

I wasn't sure how to implement that, so I left it as the defaults of the configuration file. I thought of using `networking.nameservers`, but it's empty by default because most will probably use DHCP. Any way to evaluate the host's servers in the module?
