From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meowlnir: init service
Date: Sat, 07 Jun 2025 13:02:31 +0000
Message-ID: <389114.rc2133820887@nixpkgs.nixlore.dev>
In-Reply-To: <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
References: <389114@nixpkgs.nixlore.dev> <389114.patch.9d8e600b9dd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389114#discussion_r2133820887
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/meowlnir.nix b/nixos/modules/services/matrix/meowlnir.nix
> @@ -0,0 +1,309 @@
> [...]
> +    systemd.services.meowlnir = {
> +      description = "meowlnir - opinionated Matrix moderation bot";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +      after = [ "network-online.target" ] ++ cfg.serviceDependencies;
> +
> +      restartTriggers = [ settingsFileUnsubstituted ];

This shouldn't be needed: the unit will be rebuilt when this changes already since it's referenced in `preStart`.
