From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 09 Jul 2024 12:04:02 +0000
Message-ID: <299309.rc1670403057@nixpkgs.nixlore.dev>
In-Reply-To: <299309.rc1659037690@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.rc1659037690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1670403057
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -156,18 +155,12 @@ let
> [...]
>  
>              server = {
> -              host = mkOption {
> +              address = mkOption {
>                  type = types.str;
> -                default = "localhost";
> -                example = "0.0.0.0";
> +                default = "tcp://:9091/";

Hm, yeah, I think the infinite recursion comes from `builtins.elemAt` and/or `builtins.attrValues` being eager.

Also it seems like that snippet would set the default for each authelia instance, based on the setting of the (arbitrary) first one. I don't think, that's what we want to be doing.

Try taking a `config` argument in the function for `autheliaOpts`, see comment below.
