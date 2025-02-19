From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlTestHook: add sandbox profile for Darwin
Date: Wed, 19 Feb 2025 13:33:52 +0000
Message-ID: <383377.rc1961691063@nixpkgs.nixlore.dev>
In-Reply-To: <383377@nixpkgs.nixlore.dev>
References: <383377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383377#discussion_r1961691063
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/postgresql-test-hook.section.md b/doc/hooks/postgresql-test-hook.section.md
> @@ -44,7 +44,9 @@ Bash-only variables:
>   - `postgresqlTestSetupSQL`: SQL commands to run as database administrator after startup, default: statements that create `$PGUSER` and `$PGDATABASE`.
>   - `postgresqlTestSetupCommands`: bash commands to run after database start, defaults to running `$postgresqlTestSetupSQL` as database administrator.
>   - `postgresqlEnableTCP`: set to `1` to enable TCP listening. Flaky; not recommended.
> + - `postgresqlInitCommands`: defaults to `initdb --username=postgres --auth=trust --no-sync --no-instructions`.
>   - `postgresqlStartCommands`: defaults to `pg_ctl start`.
> + - `postgresqlStopCommands`: defaults to `pg_ctl stop --mode=immediate`.

Imho, those don't need to be configurable. We should just hardcode them.
