From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 12 Feb 2024 20:10:13 +0000
Message-ID: <287611.rc1486716047@nixpkgs.nixlore.dev>
In-Reply-To: <287611.rc1486707159@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.rc1486707159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1486716047
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/heimdal.nix b/nixos/modules/services/system/kerberos/heimdal.nix
> @@ -1,68 +1,87 @@
> [...]
> +  aclConfigs = lib.pipe cfg.settings.realms [
> +    (mapAttrs (name: { acl, ... }: lib.concatMapStringsSep "\n" (
> +      { principal, access, target, ... }:
> +      "${principal}\t${lib.concatStringsSep "," (lib.toList access)}\t${target}"
> +    ) acl))
> +    (lib.mapAttrsToList (name: text:
> +      {
> +        dbname = "/var/heimdal/heimdal";

Note to self that we should add a release note about this just in case
