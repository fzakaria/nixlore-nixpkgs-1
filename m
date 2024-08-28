From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mosquitto: remove `with lib;`
Date: Wed, 28 Aug 2024 20:49:05 +0000
Message-ID: <338022.rc1735273998@nixpkgs.nixlore.dev>
In-Reply-To: <338022.patch.481df957a679@nixpkgs.nixlore.dev>
References: <338022@nixpkgs.nixlore.dev> <338022.patch.481df957a679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338022#discussion_r1735273998
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -170,23 +167,23 @@ let
> [...]
> -           ++ optional (plainLines != []) ''
> +           ++ lib.optional (plainLines != []) ''
>               ${cfg.package}/bin/mosquitto_passwd -U "$file"
>             ''
>             ++ hashedLines));
>  
> -  authPluginOptions = with types; submodule {
> +  authPluginOptions = with lib.types; submodule {

watch out, under this `with` there's no automatic checking.
