From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/heimdal: extend nixos test, fix multitarget principals in acls
Date: Wed, 12 Mar 2025 01:35:19 +0000
Message-ID: <389033.rc1990392479@nixpkgs.nixlore.dev>
In-Reply-To: <389033.patch.5418ecc5af44@nixpkgs.nixlore.dev>
References: <389033@nixpkgs.nixlore.dev> <389033.patch.5418ecc5af44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389033#discussion_r1990392479
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/kerberos/heimdal.nix b/nixos/modules/services/system/kerberos/heimdal.nix
> @@ -21,7 +21,10 @@ let
>            target,
>            ...
>          }:
> -        "${principal}\t${lib.concatStringsSep "," (lib.toList access)}\t${target}"
> +        if target != "*" && target != null then

```suggestion
        if target != "*" && target != "" then
```

This can't be null
