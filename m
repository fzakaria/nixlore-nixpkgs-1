From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: extension based hardening relaxation
Date: Sun, 10 Nov 2024 16:22:20 +0000
Message-ID: <355010.rc1835733270@nixpkgs.nixlore.dev>
In-Reply-To: <355010.rc1835732240@nixpkgs.nixlore.dev>
References: <355010@nixpkgs.nixlore.dev> <355010.rc1835732240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355010#discussion_r1835733270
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

Yep, that's true. <del>So now we just read the extraPlugins from the package instead.</del> Not yet sure how to access the plugins passed into the package.
