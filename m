From: "lytedev" <lytedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plausible: Tries to create postgres database even when configured not to
Date: Fri, 29 Mar 2024 21:22:53 +0000
Message-ID: <300088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300088
X-GitHub-Login: lytedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you follow the [PostgreSQL security guidelines from wiki.nixos.org](https://wiki.nixos.org/wiki/PostgreSQL#Security) then you disallow users to access the `postgres` user by default. When Plausible starts up it will try to create its database using the [included `createdb.sh` script](https://github.com/plausible/analytics/blob/5bf59d1d8a316151cf0d99ac5f0ed886478a8bb1/rel/overlays/createdb.sh#L4). This, in-turn will default to trying to [use the `postgres` user](https://github.com/elixir-ecto/ecto_sql/blob/11dafbbd5f4a80d7ee0c43fb31f9d530a3a2cd99/lib/ecto/adapters/postgres.ex#L182-L187) ([Elixir module attribute definition](https://github.com/elixir-ecto/ecto_sql/blob/11dafbbd5f4a80d7ee0c43fb31f9d530a3a2cd99/lib/ecto/adapters/postgres.ex#L140)) to create the database, which causes an error to be thrown which crashes the application before it can actually start.

Here's the error/crash output:
```
Mar 29 15:50:43 beefcake plausible-start[2377442]: create Plausible.Repo database if it doesn't exist
Mar 29 15:50:43 beefcake plausible-start[2377442]: 15:50:43.387 [error] Postgrex.Protocol (#PID<0.183.0>) failed to connect: ** (Postgrex.Error) FATAL 28000 (invalid_authorization_specification) no pg_hba.conf entry for host "[local]", user "plausible", database "postgres", no encryption
Mar 29 15:50:43 beefcake plausible-start[2377442]: 15:50:43.446 [error] Postgrex.Protocol (#PID<0.187.0>) failed to connect: ** (Postgrex.Error) FATAL 28000 (invalid_authorization_specification) no pg_hba.conf entry for host "[local]", user "plausible", database "postgres", no encryption
Mar 29 15:50:43 beefcake plausible-start[2377442]: ** (MatchError) no match of right hand side value: {:error, "killed"}
Mar 29 15:50:43 beefcake plausible-start[2377442]:     (plausible 0.0.1) lib/plausible_release.ex:40: anonymous fn/2 in Plausible.Release.createdb/0
Mar 29 15:50:43 beefcake plausible-start[2377442]:     (elixir 1.14.5) lib/enum.ex:2468: Enum."-reduce/3-lists^foldl/2-0-"/3
Mar 29 15:50:43 beefcake plausible-start[2377442]:     (plausible 0.0.1) lib/plausible_release.ex:39: Plausible.Release.createdb/0
Mar 29 15:50:43 beefcake plausible-start[2377442]:     nofile:1: (file)
Mar 29 15:50:43 beefcake plausible-start[2377442]:     (stdlib 4.3.1.3) erl_eval.erl:748: :erl_eval.do_apply/7
Mar 29 15:50:43 beefcake systemd[1]: plausible.service: Main process exited, code=exited, status=1/FAILURE
Mar 29 15:50:43 beefcake systemd[1]: plausible.service: Failed with result 'exit-code'.
```
### Steps To Reproduce

A module something like this ought to work:
```
services.plausible = {
  enable = true;
  database = {
    clickhouse.setup = true;
    postgres = {
      setup = false;
      dbname = "plausible";
    };
  };
};
services.postgresql = {
  enable = true;
  ensureDatabases = [
    "plausible"
  ];
  ensureUsers = [
    {
      name = "plausible";
      ensureDBOwnership = true;
    }
  ];
  authentication = pkgs.lib.mkOverride 10 ''
    local all       postgres  peer           map=superuser_map
    local sameuser  all       peer           map=superuser_map
  '';
  identMap = ''
    # map            system_user db_user
    superuser_map    root        postgres
    superuser_map    postgres    postgres
    superuser_map    daniel      postgres

    # Let other names login as themselves
    superuser_map    /^(.*)$     \1
  '';
};
```
### Expected behavior

Instead, the `createdb.sh` script which currently always runs should be hidden behind a conditional accounting for `cfg.database.postgres.setup`. It should not try to setup the database if configured to not setup the database and the administrator is expected to set it up through the PostgreSQL module.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

I don't see any listed maintainers, but I have a PR to go along with this issue.

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240323.44d0940`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/amxd2p02wx78nyaa4bkb0hjvgwhz1dq7-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300088
