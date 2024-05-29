From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 29 May 2024 00:57:07 +0000
Message-ID: <287923.rc1618040981@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc1617146623@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc1617146623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1618040981
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,199 @@
> [...]
> +          Group = cfg.group;
> +          ExecStart = utils.escapeSystemdExecArgs ([
> +              (getExe cfg.package)
> +              "--profile=${cfg.profileDir}"
> +              "--webui-port=${toString cfg.webuiPort}"
> +            ]
> +            ++ lib.optional (cfg.torrentingPort != null) "--torrenting-port=${toString cfg.torrentingPort}");
> +          TimeoutStopSec = 1800;

leaving as is for now then, thanks eclairevoyant
