From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 09 Jul 2024 12:04:36 +0000
Message-ID: <299309.rc1670403937@nixpkgs.nixlore.dev>
In-Reply-To: <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1670403937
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

```suggestion
  autheliaOpts = with lib; { name, config, ... }: {
```
This `config` will be scoped to per-instance, because `autheliaOpts` is passed to `types.submodule`.

That way, it should be possible to do warnings per affected instance.
