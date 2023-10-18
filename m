From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torrentstream: init at 1.0.1.6
Date: Wed, 18 Oct 2023 00:58:33 +0000
Message-ID: <261745.rc1362969491@nixpkgs.nixlore.dev>
In-Reply-To: <261745.patch.35e26176f1b6@nixpkgs.nixlore.dev>
References: <261745@nixpkgs.nixlore.dev> <261745.patch.35e26176f1b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261745#discussion_r1362969491
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/torrentstream.nix b/nixos/modules/services/torrent/torrentstream.nix
> @@ -0,0 +1,72 @@
> [...]
> +    systemd.services.torrentstream = {
> +      after = [ "network.target" ];
> +      description = "TorrentStream Daemon";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        ExecStart = (lib.getExe cfg.package);
> +        Restart = "on-failure";
> +        UMask = "0002";

Isn't this a bit of a weird default for a service? No write permissions for other, just read and execute? What about `007` or `077`?
