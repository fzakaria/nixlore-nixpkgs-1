From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.Ceph: Fix Mon
Date: Fri, 06 Dec 2024 16:11:14 +0000
Message-ID: <353763.rc1873613837@nixpkgs.nixlore.dev>
In-Reply-To: <353763.patch.3a59719bbde6@nixpkgs.nixlore.dev>
References: <353763@nixpkgs.nixlore.dev> <353763.patch.3a59719bbde6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353763#discussion_r1873613837
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -230,8 +230,15 @@ in
> [...]
> -        type = with lib.types; attrsOf str;
> +        type = with lib.types; attrsOf (attrsOf str);
>          default = {};
> +        example = lib.literalExpression ''
> +          {
> +            # This would create a section for a mon daemon named node1 and related
> +            # configuration for it
> +            "mon.node1" = { "public_addr" = "10.10.10.1"; };

```suggestion
            # This would create a section for a mon daemon named node1 and related configuration for it
            "mon.node1" = {
              "public_addr" = "10.10.10.1";
            };
```
