From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Sun, 10 Nov 2024 18:33:16 +0000
Message-ID: <355010.rc1835756309@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1835732240@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1835732240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1835756309
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -60,6 +61,8 @@ let
>  
>    groupAccessAvailable = versionAtLeast postgresql.version "11.0";
>  
> +  pluginNames = map (plugin: plugin.pname) cfg.plugins;
> +  wantsPlugin = plugin: elem plugin plugin pluginNames;

`postgresqlWithPackages` is the function within `pkgs.postgresql` that gets called when doing `postgresql.withPackages`. Basically a wrapper around `buildEnv`:

https://github.com/NixOS/nixpkgs/blob/a6f2dfc2572daeb1f15baa18ec3331e526660dcc/pkgs/servers/sql/postgresql/generic.nix#L347

Long story short, this somehow needs to expose which plugins it contains.

(Yes, one may be able to use `paths` for that, but that's kinda weird)
