From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 29 Jan 2025 20:22:37 +0000
Message-ID: <287923.rc1934531555@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc1934113472@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc1934113472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1934531555
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,219 @@
> [...]
> +      default = null;
> +      type = nullOr port;
> +      description = "the port passed to qbittorrent via `--torrenting-port`";
> +    };
> +
> +    serverConfig = mkOption {
> +      default = null;
> +      type = unspecified;

Thanks for the suggestions! At the moment setting any settings through `serverConfig` would make the settings "immutable". So on reboot or change all settings would be reset to default, except for the ones set in `serverConfig`. So if we apply this suggestion someone could unexpectedly find all their settings reset on a reboot/change.

I agree that it'd be good to disable UPnP by default. Unfortunately I don't think there is any other way to enable/disable UPnP than through `serverConfig`/`qbittorrent.conf`. Once we make merging of `serverConfig` with the current `qbittorrent.conf` possible your suggestion can be added.
