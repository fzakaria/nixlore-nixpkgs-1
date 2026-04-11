From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 11 Apr 2026 16:21:35 +0000
Message-ID: <424464.rc3068267384@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc3068171500@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc3068171500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3068267384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -51,6 +62,24 @@ in
> [...]
> +                  Folder = lib.linkFarm "plugins" [
> +                    {
> +                      path = "''\'''${cfg.package}/share/listenbrainz-daily-playlist.ndp";
> +                      name = "listenbrainz-daily-playlist.ndp";
> +                    }
> +                  ];
> +                '';
> +              };

No strong opinion on making it RO. But that means there are multiple places to configure plugins and you can break `services.navidrome.plugins` by setting `Folder` to something else.
