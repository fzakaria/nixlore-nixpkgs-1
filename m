From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Thu, 11 Dec 2025 20:01:44 +0000
Message-ID: <376299.rc2611901827@nixpkgs.nixlore.dev>
In-Reply-To: <376299.rc2607884065@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.rc2607884065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2611901827
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -20,36 +20,37 @@ let
> [...]
> +    bunDeps = bun.fetchDeps {
> +      inherit (finalAttrs)
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      hash = "sha256-CzQXdx2nLHHd9Fjiu4P5V5uFuhBkpzGyTBqhlLehtIw=";

Can reproduce, although I got a third hash

```
~ 
❯ nix run github:Eveeifyeve/nixpkgs/bun-hooks#cup-docker
error: hash mismatch in fixed-output derivation '/nix/store/v4j1rv2bav5a3dmcznfchsk45kd9x8fs-cup-docker-web-3.4.3-bun-deps.tar.gz.drv':
         specified: sha256-CzQXdx2nLHHd9Fjiu4P5V5uFuhBkpzGyTBqhlLehtIw=
            got:    sha256-Vor8StBPzjdymrCA0t36v423OtDKriHdebyp7zZa3bg=
error: Cannot build '/nix/store/qzl17x3fp9391wwnfcbliqyiqz64s8n7-cup-docker-web-3.4.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/nqd96ml6xqkxzdbrn2f1rrzq6dldr19g-cup-docker-web-3.4.3
error: Cannot build '/nix/store/6xgddsp2b30y8hvvg7bcdl0p9a5a24p6-cup-docker-3.4.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/j87panwlzv358n83kyhl0xigdwlr6v13-cup-docker-3.4.3

~ took 42s 
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.112-rt63, NixOwOS, 26.05 (Yarara), 26.05.20251130.2d293cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/3w2nr2aq2gp76nb6lh1alx6h10mwvp5d-source`


~ took 3s 
❯ 
```
