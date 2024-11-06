From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Add rcon paremeters to NixOS module
Date: Wed, 06 Nov 2024 17:51:13 +0000
Message-ID: <352267.rc1831479726@nixpkgs.nixlore.dev>
In-Reply-To: <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev> <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267#discussion_r1831479726
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -327,6 +348,8 @@ in
>            (playerListOption "server-adminlist" cfg.admins)
>            (playerListOption "server-whitelist" cfg.allowedPlayers)
>            (lib.optionalString (cfg.allowedPlayers != []) "--use-server-whitelist")
> +          (lib.optionalString (cfg.rConSettings != null) "--rcon-password=${cfg.rConSettings.password}")
> +          (lib.optionalString (cfg.rConSettings != null) "--rcon-bind=${cfg.rConSettings.bind_address}")

```suggestion
          (lib.optionalString (cfg.rConSettings != null) "--rcon-bind=${cfg.rConSettings.bindAddress}")
```
(to go along with my change to the definition)
