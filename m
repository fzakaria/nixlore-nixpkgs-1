From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Wed, 09 Jul 2025 12:37:26 +0000
Message-ID: <420050.rc2194920392@nixpkgs.nixlore.dev>
In-Reply-To: <420050.patch.5cd09e28ae7d@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev> <420050.patch.5cd09e28ae7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#discussion_r2194920392
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +
> +    # Test api host
> +    # Set DB password to allow connection for api host
> +    nominatim.succeed("""
> +      sudo -u postgres \
> +        psql --command "ALTER ROLE \\"nominatim-api\\" WITH PASSWORD 'password';"
> +    """)

I believe that you can set this up declaratively (see [docs](https://github.com/NixOS/nixpkgs/blob/429d8dc5920b522869f0a1db96dd68d2db27ed55/nixos/modules/services/databases/postgresql.md#assigning-extra-permissions-module-services-postgres-initializing-extra-permissions)):

```nix
systemd.services.postgresql-setup.postStart = ''
  psql --command "ALTER ROLE \\"nominatim-api\\" WITH PASSWORD 'password';
'';
```
