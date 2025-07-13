From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: generic settings; handle secrets better. + fix racy test
Date: Sun, 13 Jul 2025 11:37:25 +0000
Message-ID: <424481.rc2203360064@nixpkgs.nixlore.dev>
In-Reply-To: <424481.patch.5a8660f10fd1@nixpkgs.nixlore.dev>
References: <424481@nixpkgs.nixlore.dev> <424481.patch.5a8660f10fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424481#discussion_r2203360064
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -28,106 +100,86 @@ in
> [...]
> +
> +    services.meilisearch.settings = {
> +      # we use `listenAddress` and `listenPort` to derive the `http_addr` setting.
> +      # this is the only setting we treat like this; it's done because Misskey/Sharkey needs separate host,port for no good reason.
> +      http_addr = "${cfg.listenAddress}:${toString cfg.listenPort}";
> +
> +      # upstream's default for `db_path` is `/var/lib/meilisearch/data.ms/`, but ours is different for no reason.
> +      db_path = lib.mkDefault "/var/lib/meilisearch";

I know it would be a breaking change, but i wouldnt be opposed to changing the default, just so as to not continue living with a weird decision.
Im pretty sure this was changed along the way and wasnt the original default
