From: "rasmus-kirk" <rasmus-kirk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flood: init
Date: Tue, 02 Jan 2024 16:29:32 +0000
Message-ID: <269726.rc1439614884@nixpkgs.nixlore.dev>
In-Reply-To: <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
References: <269726@nixpkgs.nixlore.dev> <269726.patch.aff5b3aa1a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269726#discussion_r1439614884
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/flood.nix b/nixos/modules/services/torrent/flood.nix
> @@ -0,0 +1,287 @@
> [...]
> +        lib.mapAttrsToList
> +          (k: v:
> +            "--${prefix}${toString k} ${toString v}")
> +          (lib.filterAttrs (k: v: !isNull v) opt);
> +      delugeAuth = addAuthOpt "de" cfg.auth.deluge;
> +      rtorrentAuth = addAuthOpt "rt" cfg.auth.rtorrent;
> +      qbittorrentAuth = addAuthOpt "qb" cfg.auth.qbittorrent;
> +      transmissionAuth = addAuthOpt "tr" cfg.auth.transmission;

Passing in secret values through options is bad practice, as they will leak out into the nix store. So this is not really ideal. Unfortunately, Flood does not seem to have _any_ way of loading in these options declaratively without using the command line options. I am currently trying to ask on the Flood Discord if there is a current way or how a PR that addresses this would be structured.
