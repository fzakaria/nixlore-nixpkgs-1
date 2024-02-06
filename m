From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Tue, 06 Feb 2024 07:57:01 +0000
Message-ID: <279716.rc1479352456@nixpkgs.nixlore.dev>
In-Reply-To: <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev> <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#discussion_r1479352456
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,141 @@
> [...]
> +        Description = "qBittorrent-nox Daemon";
> +        Documentation = "man:qbittorrent-nox(1)";
> +      };
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/qbittorrent-nox \
> +            --profile=${cfg.dataDir} \
> +            --webui-port=${toString cfg.web.port} \

neither port options should be done with the command line options, qbittorrent has  a configuration file we can define these in, we know where its state will be after all
