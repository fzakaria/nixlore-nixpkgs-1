From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Sun, 10 Nov 2024 18:15:40 +0000
Message-ID: <355010.rc1835753657@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1835732240@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1835732240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1835753657
X-GitHub-Login: mweinelt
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

> This would not work when setting `package` to `postgresqlWithPackages ...`, right?

Sorry, but what is `postgresqlWithPackages`? How would you set it?
