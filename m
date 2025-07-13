From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: generic settings; handle secrets better. + fix racy test
Date: Sun, 13 Jul 2025 02:15:47 +0000
Message-ID: <424481.rc2203052223@nixpkgs.nixlore.dev>
In-Reply-To: <424481.patch.5a8660f10fd1@nixpkgs.nixlore.dev>
References: <424481@nixpkgs.nixlore.dev> <424481.patch.5a8660f10fd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424481#discussion_r2203052223
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -28,106 +100,86 @@ in
>      };
>  
>      listenAddress = lib.mkOption {
> -      description = "MeiliSearch listen address.";
> -      default = "127.0.0.1";
> +      default = "localhost";

Why change the default to localhost here ?
