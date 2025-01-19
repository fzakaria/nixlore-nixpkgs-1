From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/discourse: fails to start
Date: Sun, 19 Jan 2025 22:04:38 +0000
Message-ID: <375168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375168
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

databaseActuallyCreateLocally determines if we create discourse-postgresql.service but discourse.service still depends on it when host = null;
```nix
databaseActuallyCreateLocally = cfg.database.createLocally && cfg.database.host == null;
...

systemd.services.discourse-postgresql =
      let
        pgsql = config.services.postgresql;
      in
      lib.mkIf databaseActuallyCreateLocally {
        after = [ "postgresql.service" ];
        bindsTo = [ "postgresql.service" ];
        wantedBy = [ "discourse.service" ];
        partOf = [ "discourse.service" ];
        path = [
          pgsql.package
        ];
        script = ''
          set -o errexit -o pipefail -o nounset -o errtrace
          shopt -s inherit_errexit

          psql -tAc "SELECT 1 FROM pg_database WHERE datname = 'discourse'" | grep -q 1 || psql -tAc 'CREATE DATABASE "discourse" OWNER "discourse"'
          psql '${cfg.database.name}' -tAc "CREATE EXTENSION IF NOT EXISTS pg_trgm"
          psql '${cfg.database.name}' -tAc "CREATE EXTENSION IF NOT EXISTS hstore"
        '';

        serviceConfig = {
          User = pgsql.superUser;
          Type = "oneshot";
          RemainAfterExit = true;
        };
      };

...

systemd.services.discourse = {
      wantedBy = [ "multi-user.target" ];
      after = [
        "redis-discourse.service"
        "postgresql.service"
        "discourse-postgresql.service" # < This is here even when createLocally = false;
      ];

...

```
This causes an issue when we want to connect to a postgresql service by socket but not have it managed by services.discourse.database

### Steps to reproduce

The below config is made so I can use discourse, but with my own postgres management
This is so I can get around the services.postgresql.ensureUsers.*.passwordFile issue: https://github.com/NixOS/nixpkgs/pull/326306
This is also in my opinion more secure since im not having to footgun a secret in a .drv
```nix
services.discourse.database = {
  # Note the lack of a host = "Discourse"; because we want to use a socket
  createLocally = false; # We want to manage the database with services.postgresql
};
services.postgresql = {
  enable = true;
  checkConfig = true;
  ensureDatabases = [ "discourse" ];
  ensureUsers = [
    { name = "discourse"; ensureClauses.login = true; ensureDBOwnership = true;}
  ];
  authentication = ''
    #type         database        DBuser          origin-address  auth-method
    local         all             discourse                       trust         # for database usage
    local         all             postgres                        trust         # for local superuser access
  ''
};
```
At runtime the discourse-progresql.service doesn't exist due to `lib.mkIf databaseActuallyCreateLocally {...}`

### Expected behaviour

databaseActuallyCreateLocally should only handle the ensureDatabases = [ "discourse" ]; equivalent of the module.

### Screenshots

service not started:
![Image](https://github.com/user-attachments/assets/8b97308a-a1db-42dc-8c6a-fed99dbfdd9f)

Failing to start:
![Image](https://github.com/user-attachments/assets/d311b0ce-2384-49cd-8043-b04b276995c8)

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

Built with nixos-rebuild build-vm
![Image](https://github.com/user-attachments/assets/d4e3eb39-a44b-4521-9a18-db8ffffae5af)

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375168
