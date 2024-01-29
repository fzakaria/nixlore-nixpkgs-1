From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Mon, 29 Jan 2024 16:00:16 +0000
Message-ID: <279716.rc1469816986@nixpkgs.nixlore.dev>
In-Reply-To: <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev> <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#discussion_r1469816986
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    services.qbittorrent-nox.package = mkDefault (pkgs.qbittorrent-nox);
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' 0770 ${cfg.user} ${cfg.group}"
> +      "d '${cfg.dataDir}/.config' 0770 ${cfg.user} ${cfg.group}"
> +      "d '${cfg.dataDir}/.config/qBittorrent' 0770 ${cfg.user} ${cfg.group}"
> +    ];

Use `systemd.tmpfiles.settings`.
