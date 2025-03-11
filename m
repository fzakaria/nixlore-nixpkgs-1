From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Tue, 11 Mar 2025 02:23:23 +0000
Message-ID: <386878.rc1988264924@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1986315393@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1986315393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1988264924
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/openbao-postgresql.nix b/nixos/tests/openbao-postgresql.nix
> @@ -0,0 +1,73 @@
> [...]
> +        GRANT CREATE ON SCHEMA public TO openbaouser;
> +      '';
> +    };
> +
> +  testScript = ''
> +    secretConfig = """
> +        storage "postgresql" {
> +          connection_url = "postgres://openbaouser:thisisthepass@localhost/postgres?sslmode=disable"

After much cursing and getting distracted with bug reports that look similar but unrelated, I realized the connect string was connecting to the wrong database.

Fixed.
