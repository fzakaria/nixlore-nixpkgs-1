From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: postgresql on darwin with tests enabled
Date: Sun, 12 Jan 2025 15:44:37 +0000
Message-ID: <371242.c2585784833@nixpkgs.nixlore.dev>
In-Reply-To: <371242@nixpkgs.nixlore.dev>
References: <371242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371242#issuecomment-2585784833
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other packages fail with this same error. `postgresql-simple` on x86_64-darwin, for example:

https://hydra.nixos.org/build/281936070

It built fine as of https://hydra.nixos.org/build/280560529. This log has:

```
waiting for server to start....2024-11-25 10:51:20.073 UTC [39128] LOG:  starting PostgreSQL 16.5 on x86_64-apple-darwin24.1.0, compiled by clang version 16.0.6, 64-bit
2024-11-25 10:51:20.073 UTC [39128] LOG:  listening on Unix socket "/private/tmp/nix-build-postgresql-simple-0.7.0.0.drv-0/run/postgresql/.s.PGSQL.5432"
2024-11-25 10:51:20.083 UTC [39131] LOG:  database system was shut down at 2024-11-25 10:51:19 UTC
2024-11-25 10:51:20.093 UTC [39128] LOG:  database system is ready to accept connections
```

That shows us that initdb / postgres was running fine back then. And it was running with 16.5 already.

Thus: This failure appearing is not related to us enabling the tests on darwin and is also not related to updating postgresql.

What else changed?

> (Hydra emulates x86_64-darwin on aarch64-darwin).

@emilazy is this something that recently (since November 25 last year) changed?

If not, then something for darwin changed in nixpkgs which is causing those failures.
