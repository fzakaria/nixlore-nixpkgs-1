From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 09 Jul 2024 17:04:28 +0000
Message-ID: <299309.rc1670892713@nixpkgs.nixlore.dev>
In-Reply-To: <299309.rc1670403937@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.rc1670403937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1670892713
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -8,7 +8,6 @@ let
>    cfg = config.services.authelia;
>  
>    format = pkgs.formats.yaml { };
> -  configFile = format.generate "config.yml" cfg.settings;
>  
>    autheliaOpts = with lib; { name, ... }: {

Using `config` here allows for accessing the instance configuration (thank you for the tip), however I still get the infinite recursion :/

I think that it is because I try to lazily define `settings` (i.e. the `address` option of the submodule `settings`) while trying to access the "final state" of `settings` (i.e. the `host`/`port`/`path`).

When I set the condition to something outside `settings` (e.g. `config.enable`), it works.
It is when I try to use something in `settings` that it breaks.

Also, when using eager functions (e.g. `lib.optionalString`), it compiles, but the key is still defined in the YAML configuration file (`address: ''`), and Authelia yells about defining both old and new keys.
