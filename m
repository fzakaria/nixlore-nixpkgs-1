From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/karakeep: expose meilisearch dumpless upgrades
Date: Thu, 19 Jun 2025 13:37:12 +0000
Message-ID: <418146.rc2157043367@nixpkgs.nixlore.dev>
In-Reply-To: <418146.patch.828e7a12a032@nixpkgs.nixlore.dev>
References: <418146@nixpkgs.nixlore.dev> <418146.patch.828e7a12a032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418146#discussion_r2157043367
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -4,220 +4,289 @@
> [...]
> -        Group = "karakeep";
> -        ExecStart = "${cfg.package}/lib/karakeep/start-workers";
> -        StateDirectory = "karakeep";
> -        EnvironmentFile = environmentFiles;
> -        PrivateTmp = "yes";
> +      # TODO: remove when this is either handled by karakeep or becomes default
> +      #       in services.meilisearch.
> +      dumplessUpgrade = lib.mkOption {

this option is not doing anything? it should set the value of ` services.meilisearch.dumplessUpgrade` in this file.
