From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 01:34:15 +0000
Message-ID: <261745.rc1362992504@nixpkgs.nixlore.dev>
In-Reply-To: <261745.rc1362970380@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.rc1362970380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1362992504
X-GitHub-Login: 3JlOy-PYCCKUi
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

I don't know how to deal with dataDir, if DynamicUser is used, the user doesn't exist (not in /etc/passwd), so I can't create a directory via tmpfiles
