From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] openbao: add module and tests
Date: Sun, 09 Mar 2025 22:16:54 +0000
Message-ID: <386878.rc1986433759@nixpkgs.nixlore.dev>
In-Reply-To: <386878.rc1986315393@nixpkgs.nixlore.dev>
References: <386878@nixpkgs.nixlore.dev> <386878.rc1986315393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386878#discussion_r1986433759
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

I tried, but it is currently failing.

```
machine # [   72.599247] systemd[1]: Started OpenBao server daemon.
machine # [   72.657906] postgres[1947]: [1947] ERROR:  permission denied for schema public at character 28
machine # [   72.658408] postgres[1947]: [1947] STATEMENT:  CREATE TABLE IF NOT EXISTS "openbao_kv_store" (parent_path TEXT COLLATE "C" NOT NULL,  path        TEXT COLLATE "C",  key         TEXT COLLATE "C",  value       BYTEA,  CONSTRAINT pkey PRIMARY KEY (path, key));
machine # [   72.659541] bao[1939]: Error initializing storage of type postgresql: failed to create table: ERROR: permission denied for schema public (SQLSTATE 42501)
```

Wonder what I am doing wrong here.
