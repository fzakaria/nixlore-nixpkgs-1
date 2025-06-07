From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Sat, 07 Jun 2025 13:03:59 +0000
Message-ID: <389114.rc2133821139@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2133821139
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,309 @@
> [...]
> +      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +
> +      restartTriggers = [ settingsFileUnsubstituted ];
> +      preStart = ''
> +        # ensure that the data directory is set up correctly
> +        mkdir -p ${cfg.dataDir}
> +        chmod 755 ${cfg.dataDir}

Doesn't this need elevated permissions?
I do wonder if it wouldn't be simpler to just assume `/var/lib/meowlnir` here and let systemd do the rest.
You essentially make this assumption already since `StateDirectory = baseNameOf dataDir` implies that this is in `/var/lib` already.
