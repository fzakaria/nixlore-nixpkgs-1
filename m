From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Add rcon paremeters to NixOS module
Date: Tue, 14 Oct 2025 01:42:14 +0000
Message-ID: <352267.rc2427694993@nixpkgs.nixlore.dev>
In-Reply-To: <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev> <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267#discussion_r2427694993
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -338,6 +360,9 @@ in
>            (lib.optionalString (cfg.mods != [ ]) "--mod-directory=${modDir}")
>            (playerListOption "server-adminlist" cfg.admins)
>            (playerListOption "server-whitelist" cfg.allowedPlayers)
> +          (lib.optionalString (cfg.allowedPlayers != []) "--use-server-whitelist")

I think this accidentally got duplicated
