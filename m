From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stash: refactor; 0.25.1 -> 0.27.2; nixos/stash: init
Date: Tue, 03 Sep 2024 20:56:05 +0000
Message-ID: <323231.rc1742682901@nixpkgs.nixlore.dev>
In-Reply-To: <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
References: <323231@nixpkgs.nixlore.dev> <323231.patch.8814ab8ab5a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323231#discussion_r1742682901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -0,0 +1,504 @@
> [...]
> +  };
> +  settingsDefault = {
> +    blobs_path = "${cfg.dataDir}/blobs";
> +    cache = "${cfg.dataDir}/cache";
> +    database = "${cfg.dataDir}/stash-go.sqlite";
> +    generated = "${cfg.dataDir}/generated";
> +    plugins_path = if (cfg.mutablePlugins) then "${cfg.dataDir}/plugins" else cfg.plugins;
> +    scrapers_path = if (cfg.mutableScrapers) then "${cfg.dataDir}/scrapers" else cfg.scrapers;

The here () are useless
