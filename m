From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: update elasticsearch configuration
Date: Mon, 13 Nov 2023 16:25:29 +0000
Message-ID: <262601.rc1391351710@nixpkgs.nixlore.dev>
In-Reply-To: <262601.patch.220782be5cbc@nixpkgs.nixlore.dev>
References: <262601@nixpkgs.nixlore.dev> <262601.patch.220782be5cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262601#discussion_r1391351710
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -33,13 +33,15 @@ let
>      PAPERCLIP_ROOT_PATH = "/var/lib/mastodon/public-system";
>      PAPERCLIP_ROOT_URL = "/system";
>      ES_ENABLED = if (cfg.elasticsearch.host != null) then "true" else "false";
> -    ES_HOST = cfg.elasticsearch.host;
> -    ES_PORT = toString(cfg.elasticsearch.port);
> +    ES_PRESET = cfg.elasticsearch.preset;

Could you also make this conditional on `cfg.elasticsearch.host`?
