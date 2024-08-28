From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.mosquitto: remove `with lib;`
Date: Wed, 28 Aug 2024 20:57:30 +0000
Message-ID: <338022.rc1735282412@nixpkgs.nixlore.dev>
In-Reply-To: <338022.rc1735273998@nixpkgs.nixlore.dev>
References: <338022@nixpkgs.nixlore.dev> <338022.rc1735273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338022#discussion_r1735282412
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

No, no suggestion as such.

I've found that when I make errors, it's in the following conditions:

1. `nix-instantiate --parse` succeeds
2. Because there's a symbol that was previously looked up in the top-level with
3. That now is "looked up" in the lower with
4. And there's no test of the NixOS module that would exercise the code.

`nixosTests.mosquitto` exists, so I'll definitely run that before merging. But the other "watch out" signals are there.
