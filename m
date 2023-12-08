From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: Add required stream_compress packages
Date: Fri, 08 Dec 2023 13:25:09 +0000
Message-ID: <272646.rc1420436667@nixpkgs.nixlore.dev>
In-Reply-To: <272646.patch.1440b865c08f@nixpkgs.nixlore.dev>
References: <272646@nixpkgs.nixlore.dev> <272646.patch.1440b865c08f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272646#discussion_r1420436667
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -232,12 +271,15 @@ in
> [...]
>            value = {
>              description = "Takes BTRFS snapshots and maintains retention policies.";
>              unitConfig.Documentation = "man:btrbk(1)";
> -            path = [ "/run/wrappers" ] ++ cfg.extraPackages;
> +            path = [ "/run/wrappers" ]
> +              ++ cfg.extraPackages
> +              ++ (if instance.settings.stream_compress == "no" then []
> +                else [ (getAttr instance.settings.stream_compress streamCompressMap) ]);

```suggestion
              ++ lib.optional (instance.settings.stream_compress == "no") (getAttr instance.settings.stream_compress streamCompressMap);
```
we can shorten that a bit
