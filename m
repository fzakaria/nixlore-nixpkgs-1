From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: add postgresql wal2json test
Date: Fri, 31 May 2024 16:43:38 +0000
Message-ID: <315095.rc1622695800@nixpkgs.nixlore.dev>
In-Reply-To: <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
References: <315095@nixpkgs.nixlore.dev> <315095.patch.554ec1c0f044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315095#discussion_r1622695800
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal2json.nix b/nixos/tests/postgresql-wal2json.nix
> @@ -0,0 +1,53 @@
> [...]
> +, pkgs ? import ../.. { inherit system config; }
> +, postgresql ? null }:
> +
> +let
> +  makeTest = import ./make-test-python.nix;
> +  makePostgresqlWal2jsonTest = subTestName: postgresqlPackage: let
> +  in makeTest {
> +    name = "postgresql-wal2json-${subTestName}";

```suggestion
  makePostgresqlWal2jsonTest = postgresqlPackage: let
  in makeTest {
    name = "postgresql-wal2json-${postgresqlPackage.name}";
```

This will give us, for example, `postgresql-jit-16.3`, instead of `postgresql_16_jit` from the attribute names. Makes for a better name overall.
