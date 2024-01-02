From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nixos/qbittorrent init
Date: Tue, 02 Jan 2024 20:04:36 +0000
Message-ID: <278239.rc1439778036@nixpkgs.nixlore.dev>
In-Reply-To: <278239.rc1439303792@nixpkgs.nixlore.dev>
References: <278239@nixpkgs.nixlore.dev> <278239.rc1439303792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278239#discussion_r1439778036
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,150 @@
> [...]
> +            group = cfg.group;
> +            argument = "${conf}";
> +          };
> +        };
> +      };
> +      # following https://github.com/qbittorrent/qBittorrent/blob/master/dist/unix/systemd/qbittorrent-nox%40.service.in
> +      services.qbittorrent = {
> +        description = "qbittorrent BitTorrent client";

to enable the ability to easily define which package is used for this module I believe so yeah. though I was unaware it had a service so I'll check it out regardless.

another thing is the definition of its working directory and the `--profile` option on the run line. it seems cleaner but if there's a nicer way to use the existing service while keeping these options please let me know
