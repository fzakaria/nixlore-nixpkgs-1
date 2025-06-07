From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 00:09:11 +0000
Message-ID: <391544.rc2133088795@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133088795
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1233,13 +1252,25 @@ let
> [...]
> +                  modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
> +                  prefix = loc;
> +                };
> +              in
> +              {
> +                headError = checkDefsForError check loc defs;
> +                value = configuration.config;
> +                valueMeta = configuration;

This will be invaluable :rocket:
