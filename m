From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rtorrent: add systemd hardening configuration
Date: Mon, 24 Jun 2024 16:45:13 +0000
Message-ID: <321987.rc1651334215@nixpkgs.nixlore.dev>
In-Reply-To: <321987.patch.406ebf3ad6bc@nixpkgs.nixlore.dev>
References: <321987@nixpkgs.nixlore.dev> <321987.patch.406ebf3ad6bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321987#discussion_r1651334215
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -203,6 +203,30 @@ in {
>              ExecStart="${cfg.package}/bin/rtorrent -n -o system.daemon.set=true -o import=${rtorrentConfigFile}";
>              RuntimeDirectory = "rtorrent";
>              RuntimeDirectoryMode = 755;

```suggestion
            RuntimeDirectoryMode = 750;
```

Maybe not world-readable? And add a UMask.
