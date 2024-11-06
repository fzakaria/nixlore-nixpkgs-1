From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] factorio: Add rcon paremeters to NixOS module
Date: Wed, 06 Nov 2024 17:49:55 +0000
Message-ID: <352267.rc1831477631@nixpkgs.nixlore.dev>
In-Reply-To: <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
References: <352267@nixpkgs.nixlore.dev> <352267.patch.fb8fc8f68d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352267#discussion_r1831477631
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/factorio.nix b/nixos/modules/services/games/factorio.nix
> @@ -283,6 +283,27 @@ in
>            Autosaving on connected Windows clients will be disabled regardless of autosave_only_on_server option.
>          '';
>        };
> +
> +      rConSettings = lib.mkOption {
> +        description = "Rcon submodule";
> +        type = lib.types.submodule {

```suggestion
        description = "Rcon submodule";
        default = null;
        type = lib.types.nullOr (lib.types.submodule {
```

(I think this is what you intended, based on you testing `rConSettings != null` below)
