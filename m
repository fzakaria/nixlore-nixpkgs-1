From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: create music folder with systemd.tmpfiles
Date: Tue, 11 Mar 2025 19:37:31 +0000
Message-ID: <385295.rc1990007860@nixpkgs.nixlore.dev>
In-Reply-To: <385295.rc1989922227@nixpkgs.nixlore.dev>
References: <385295@nixpkgs.nixlore.dev> <385295.rc1989922227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385295#discussion_r1990007860
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -96,6 +96,10 @@ in
>              mode = "700";
>              inherit (cfg) user group;
>            };
> +          "${cfg.settings.MusicFolder or (WorkingDirectory + "/music")}"."d" = {
> +            mode = "700";
> +            inherit (cfg) user group;

Oh that's great, [systemd tempfiles.d](https://www.freedesktop.org/software/systemd/man/latest/tmpfiles.d.html) is new to me!
> Optionally, if prefixed with ":", the configured access mode is only applied when creating new inodes, and if the inode the line refers to already exists, its access mode is left in place unmodified.
