From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 25 Jan 2026 15:25:05 +0000
Message-ID: <287923.rc2725623398@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc2554658534@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc2554658534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2725623398
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,238 @@
> [...]
> +            inherit (cfg) user group;
> +          };
> +          "${cfg.profileDir}/qBittorrent/config/"."d" = {
> +            mode = "755";
> +            inherit (cfg) user group;
> +          };
> +          "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"."L+" = mkIf (cfg.serverConfig != { }) {
> +            mode = "1400";

A PR was made a couple days ago, changing this behavior. We could continue this discussion there: https://github.com/NixOS/nixpkgs/pull/482534.
