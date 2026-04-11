From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Sat, 11 Apr 2026 14:50:25 +0000
Message-ID: <424464.rc3068172171@nixpkgs.nixlore.dev>
In-Reply-To: <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.patch.0541efdcf6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3068172171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -27,7 +30,15 @@ in
> [...]
> +        example = ''
> +          pkgs.navidrome.override {
> +            plugins = with pkgs.navidromePlugins; [
> +              listenbrainz-daily-playlist
> +            ];
> +          }
> +        '';
> +      };

Instead, offer a plugins option and create a `finalPackage` attribute where you apply the given plugins.

That [finalPackage](https://search.nixos.org/options?channel=25.11&query=finalPackage) can then be re-exposed as a read-only module option.
