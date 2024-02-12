From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Mon, 12 Feb 2024 20:01:13 +0000
Message-ID: <287611.rc1486707159@nixpkgs.nixlore.dev>
In-Reply-To: <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev> <287611.patch.195d155a1c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#discussion_r1486707159
X-GitHub-Login: dblsaiko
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

```suggestion
        dbname = "/var/lib/heimdal/heimdal";
```

Right, StateDirectory should be under /var/lib. I don't think it should be an issue though considering Heimdal was completely broken until recently so I doubt anyone has a KDC using it running...
