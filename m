From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/rtorrent: add systemd hardening configuration
Date: Mon, 24 Jun 2024 22:08:50 +0000
Message-ID: <321987.rc1651696538@nixpkgs.nixlore.dev>
In-Reply-To: <321987.patch.406ebf3ad6bc@nixpkgs.nixlore.dev>
References: <321987@nixpkgs.nixlore.dev> <321987.patch.406ebf3ad6bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321987#discussion_r1651696538
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/rtorrent.nix b/nixos/modules/services/torrent/rtorrent.nix
> @@ -202,7 +204,31 @@ in {
>              ExecStartPre=''${pkgs.bash}/bin/bash -c "if test -e ${cfg.dataDir}/session/rtorrent.lock && test -z $(${pkgs.procps}/bin/pidof rtorrent); then rm -f ${cfg.dataDir}/session/rtorrent.lock; fi"'';

Unrelated, but it should use `getExe` in both bash and pidof.
