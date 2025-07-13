From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: generic settings; handle secrets better. + fix racy test
Date: Sun, 13 Jul 2025 18:39:54 +0000
Message-ID: <424481.rc2203489527@nixpkgs.nixlore.dev>
In-Reply-To: <424481.rc2203360064@nixpkgs.nixlore.dev>
References: <424481@nixpkgs.nixlore.dev> <424481.rc2203360064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424481#discussion_r2203489527
X-GitHub-Login: sodiboo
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

I also want to change this default. But it should be done in a separate PR, with discussion focused on how best to do this change.
