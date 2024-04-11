From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/movim: init, movim: additions + patches
Date: Thu, 11 Apr 2024 06:35:45 +0000
Message-ID: <296641.rc1560498094@nixpkgs.nixlore.dev>
In-Reply-To: <296641.patch.0ba23300dec9@nixpkgs.nixlore.dev>
References: <296641@nixpkgs.nixlore.dev> <296641.patch.0ba23300dec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296641#discussion_r1560498094
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -0,0 +1,711 @@
> [...]
> +      tmpfiles.rules = with cfg; [
> +        "d ${cfg.dataDir}/             0710 ${user} ${group} - -"
> +        "d ${cfg.dataDir}/public       0750 ${user} ${group} - -"
> +        "d ${cfg.dataDir}/public/cache 0750 ${user} ${group} - -"
> +        "d ${cfg.runtimeDir}/          0700 ${user} ${group} - -"
> +        "d ${cfg.runtimeDir}/cache     0700 ${user} ${group} - -"
> +        "d ${cfg.logDir}               0700 ${user} ${group} - -"
> +      ];

there is tmpfiles.settings now, which allows for a more nix like syntax
