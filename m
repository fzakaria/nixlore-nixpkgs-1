From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 12 Feb 2024 16:52:51 +0000
Message-ID: <287611.rc1486486351@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1485608855@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1485608855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1486486351
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/default.nix b/nixos/modules/services/system/kerberos/default.nix
> @@ -1,75 +1,96 @@
> [...]
>        enable = lib.mkEnableOption (lib.mdDoc "the kerberos authentication server");
>  
> -      realms = mkOption {
> -        type = types.attrsOf (types.submodule realm);
> -        description = lib.mdDoc ''
> -          The realm(s) to serve keys for.
> +      settings = let
> +        aclEntry = {

I'm a bit confused. Are you proposing I move the existing `types.submodule` from the option type? I'm open to doing it, but I'd like to know whether you intended another effect.
