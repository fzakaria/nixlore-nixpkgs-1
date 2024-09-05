From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mpd: remove `with lib;`
Date: Thu, 05 Sep 2024 17:47:40 +0000
Message-ID: <339100.rc1745942067@nixpkgs.nixlore.dev>
In-Reply-To: <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
References: <339100@nixpkgs.nixlore.dev> <339100.patch.674e5ad68a64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339100#discussion_r1745942067
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpd.nix b/nixos/modules/services/audio/mpd.nix
> @@ -242,13 +239,13 @@ in {
>            ExecStart = [ "" "${pkgs.mpd}/bin/mpd --systemd /run/mpd/mpd.conf" ];
>            RuntimeDirectory = "mpd";
>            StateDirectory = []
> -            ++ optionals (cfg.dataDir == "/var/lib/${name}") [ name ]
> -            ++ optionals (cfg.playlistDirectory == "/var/lib/${name}/playlists") [ name "${name}/playlists" ]
> -            ++ optionals (cfg.musicDirectory == "/var/lib/${name}/music")        [ name "${name}/music" ];
> +            ++ lib.optionals (cfg.dataDir == "/var/lib/${name}") [ name ]
> +            ++ lib.optionals (cfg.playlistDirectory == "/var/lib/${name}/playlib.lists") [ name "${name}/playlib.lists" ]

revert
