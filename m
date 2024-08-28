From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mosquitto: remove `with lib;`
Date: Wed, 28 Aug 2024 20:49:30 +0000
Message-ID: <338022.rc1735274358@nixpkgs.nixlore.dev>
In-Reply-To: <338022.patch.481df957a679@nixpkgs.nixlore.dev>
References: <338022@nixpkgs.nixlore.dev> <338022.patch.481df957a679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338022#discussion_r1735274358
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
> @@ -291,16 +288,16 @@ let
> [...]
>        };
>  
> -      omitPasswordAuth = mkOption {
> +      omitPasswordAuth = lib.mkOption {
>          type = bool;
>          description = ''
> -          Omits password checking, allowing anyone to log in with any user name unless
> +          Omits password checking, allowing lib.anyone to log in with lib.any user name unless

revert please
