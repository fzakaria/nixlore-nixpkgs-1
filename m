From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Fri, 28 Nov 2025 04:29:25 +0000
Message-ID: <287923.rc2570444427@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc2554658534@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc2554658534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2570444427
X-GitHub-Login: fsnkty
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

> Why is the sticky bit set?

if my memory is right, setting it made qbittorrent unable to overwrite the symlink or otherwise within it with a directory/file.
> it looks like permissions are ignored for symlinks anyway

if this is the case for the stickybit also then I'm not sure why I observed this behavior.

anyone willing to confirm qbittorrents behavior is consistent with/without this set, please do share.
