From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 01:38:55 +0000
Message-ID: <261745.rc1363002337@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1362970380@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1362970380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1363002337
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,72 @@
> [...]
> +    services.torrentstream.package = lib.mkDefault pkgs.torrentstream;
> +    users.groups.torrentstream = { };
> +    users.users.torrentstream = {
> +      isSystemUser = true;
> +      group = "torrentstream";
> +      description = "TorrentStream Daemon user";
> +      home = dataDir;
> +    };

I'm not gonna advocate for `DynamicUser` if it causes a lot of trouble, but maybe it would be better to use `StateDirectory` as a default `dataDir`, and just assume people actually create the directory in question if they override it?
