From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: fix docs on default package
Date: Sat, 14 Jun 2025 21:30:47 +0000
Message-ID: <416806.rc2147340833@nixpkgs.nixlore.dev>
In-Reply-To: <416806.patch.2a6405fb153f@nixpkgs.nixlore.dev>
References: <416806@nixpkgs.nixlore.dev> <416806.patch.2a6405fb153f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416806#discussion_r2147340833
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -21,7 +21,12 @@ To enable PostgreSQL, add the following to your {file}`configuration.nix`:
> [...]
>  ```
> -Note that you are required to specify the desired version of PostgreSQL (e.g. `pkgs.postgresql_15`). Since upgrading your PostgreSQL version requires a database dump and reload (see below), NixOS cannot provide a default value for [](#opt-services.postgresql.package) such as the most recent release of PostgreSQL.
> +
> +The default PostgreSQL version is approximately the latest major version available on the NixOS release
> +matching your [`system.stateVersion`](#opt-system.stateVersion).
> +This is because PostgreSQL upgrades require a manual migration process (see below).
> +Hence, upgrades must happen by setting [`services.postgresql.package`](#opt-services.postgresql.package)
> +explicitly.

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#one-sentence-per-line

```suggestion
The default PostgreSQL version is approximately the latest major version available on the NixOS release matching your [`system.stateVersion`](#opt-system.stateVersion).
This is because PostgreSQL upgrades require a manual migration process (see below).
Hence, upgrades must happen by setting [`services.postgresql.package`](#opt-services.postgresql.package) explicitly.
```
