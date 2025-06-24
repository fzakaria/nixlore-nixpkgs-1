From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/newt: init
Date: Tue, 24 Jun 2025 21:26:53 +0000
Message-ID: <414337.rc2164943185@nixpkgs.nixlore.dev>
In-Reply-To: <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
References: <414337@nixpkgs.nixlore.dev> <414337.patch.9501130c3886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414337#discussion_r2164943185
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -0,0 +1,166 @@
> [...]
> +      # provide path to file to keep secrets out of the nix store
> +      secretFile = lib.mkOption {
> +        type = with lib.types; nullOr path;
> +        default = null;
> +        description = ''
> +          Path to the file containing a unique secret (not shared and kept private), used to authenticate the client ID with the websocket in order to receive commands. Specified by Pangolin on site creation.
> +        '';
> +      };

and this can be removed if the environment option takes in a file.
