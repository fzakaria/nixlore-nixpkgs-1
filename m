From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.postgresql.*: fix eval
Date: Mon, 20 Jan 2025 11:00:18 +0000
Message-ID: <375292.rc1922217262@nixpkgs.nixlore.dev>
In-Reply-To: <375292.patch.7ab1e888334d@nixpkgs.nixlore.dev>
References: <375292@nixpkgs.nixlore.dev> <375292.patch.7ab1e888334d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375292#discussion_r1922217262
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql/anonymizer.nix b/nixos/tests/postgresql/anonymizer.nix
> @@ -109,7 +109,7 @@ let
>  in
>  lib.recurseIntoAttrs (
>    lib.concatMapAttrs (n: p: { ${n} = makeTestFor p; }) (
> -    lib.filterAttrs (_: p: !p.pkgs.anonymizer.meta.broken) pkgs.postgresqlVersions
> +    lib.filterAttrs (_: p: lib.getName p == "postgresql" && !p.pkgs.anonymizer.meta.broken) pkgs.postgresqlVersions

This would filter out all the `-jit` variants, too.

Maybe we just do this instead?

```suggestion
    lib.filterAttrs (_: p: p ? pkgs && !p.pkgs.anonymizer.meta.broken) pkgs.postgresqlVersions
```
