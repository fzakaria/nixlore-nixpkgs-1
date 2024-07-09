From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 09 Jul 2024 17:59:42 +0000
Message-ID: <299309.rc1670951311@nixpkgs.nixlore.dev>
In-Reply-To: <299309.rc1670403937@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.rc1670403937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1670951311
X-GitHub-Login: bendlas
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

Hm :/ I'd have to take a look to say more, but I guess last resort would be a top-level `mapAttrsToList`, to generate `config.warnings` manually ....
