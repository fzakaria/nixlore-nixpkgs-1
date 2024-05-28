From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Tue, 28 May 2024 23:41:47 +0000
Message-ID: <287923.rc1617997521@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc1617146623@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc1617146623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1617997521
X-GitHub-Login: eclairevoyant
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

The 30 min was intentional. And as per https://github.com/qbittorrent/qBittorrent/pull/15414#issuecomment-912270943, shutdown time was already considered. See also https://github.com/qbittorrent/qBittorrent/issues/15381#issuecomment-912080617.
