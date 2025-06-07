From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Sat, 07 Jun 2025 13:05:09 +0000
Message-ID: <389114.rc2133821614@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2133821614
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,309 @@
> [...]
> +    };
> +    systemd.services.matrix-synapse = lib.mkIf cfg.registerToSynapse {
> +      serviceConfig.SupplementaryGroups = [ "meowlnir" ];
> +    };
> +
> +    services.meowlnir.settings = {
> +      # Note: this is defined here to avoid the docs depending on `config`
> +      homeserver.domain = lib.mkDefault config.services.matrix-synapse.settings.server_name;

You should be able to also do this with `defaultText` fwiw.
