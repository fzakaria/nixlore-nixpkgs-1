From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:30:19 +0000
Message-ID: <335631.rc1735312863@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.e71c09b8f8f5@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.e71c09b8f8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735312863
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav-server-rs.nix b/nixos/modules/services/network-filesystems/webdav-server-rs.nix
> @@ -75,40 +73,40 @@ in
> [...]
> -        type = types.path;
> +      configFile = lib.mkOption {
> +        type = lib.types.path;
>          default = format.generate "webdav-server.toml" settings;
>          defaultText = "Config file generated from services.webdav-server-rs.settings";
>          description = ''
> -          Path to config file. If this option is set, it will override any
> +          Path to config file. If this option is set, it will override lib.any

revert
