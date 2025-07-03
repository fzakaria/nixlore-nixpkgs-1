From: "HritwikSinghal" <HritwikSinghal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/bookstack: new module issues with mandatory DB_PASSWORD_FILE option
Date: Thu, 03 Jul 2025 22:05:45 +0000
Message-ID: <422234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422234
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I've moved from old bookstack module to the new one introduced in [nixpkgs-unstable](https://github.com/NixOS/nixpkgs/pull/389071) and i am facing issues with bookstack not loading on web. 


The new module has `services.bookstack.settings.DB_PASSWORD_FILE` option with no default value. which means we HAVE TO set its value regardless if we want to use a db with password or not.  otherwise it throws `error: The option 'services.bookstack.settings.DB_PASSWORD_FILE' was accessed but has no value defined. Try setting the option.`

The previous module didn't have this submodule option exposed directly, and we could have set it manually if we wanted. 

so we create a mysql instance using nix, on the same machine as bookstack, like below (this was how previous module created DB by exposing `services.bookstack.database.createLocally` option)

```nix
      services.mysql = {
        enable = true;
        ensureDatabases = [ "bookstack" ];
        ensureUsers = [
          {
            name = "bookstack";
            ensurePermissions = {
              "bookstack.*" = "ALL PRIVILEGES";
            };
          }
        ];
      };
```

from `services.mysql.ensureUsers` doc: 

```
using 'services.mysql.ensureUsers' ensures that the specified users exist and have at least the ensured permissions. The MySQL users will be identified using Unix socket authentication. This authenticates the Unix user with the same name only, and that without the need for a password.
```

So this means we cannot set a password without recreating the user manually again.

i've tried setting password manually without re-creating the user, but mysql throws `ERROR 1699 (HY000): SET PASSWORD is not applicable for users authenticating via unix_socket plugin`.

Can we make this optional as ideally we don't need to set password for databases in this case and we need to create the `DB_PASSWORD_FILE` file, otherwise the bookstack-setup throws error.

---

LMK if i am missing any steps to properly setup bookstack

- we might need to update the [wiki](https://wiki.nixos.org/wiki/Bookstack) page on how to properly deploy bookstack with this new module.
- Can we add `services.bookstack.nginx.enable` to enable nginx. 
- Also can we bring back `services.bookstack.database.createLocally` ?

### Steps to reproduce

enable bookstack like below

```nix
      services.bookstack = {
        enable = true;
        user = "bookstack";

        settings = {
          APP_KEY_FILE = "/var/lib/something"; 
          APP_URL = "http://${fqdn}";
          DB_HOST = "localhost";
          DB_PORT = 3306;
          DB_USERNAME = "bookstack";
          DB_DATABASE = "bookstack";

          DB_PASSWORD_FILE = "/var/lib/data/mysql_secret";
        };
      };
      nginx = {
      };
```

and creating a mysql on the same box like below

```nix
      services.mysql = {
        enable = true;
        ensureDatabases = [ "bookstack" ];
        ensureUsers = [
          {
            name = "bookstack";
            ensurePermissions = {
              "bookstack.*" = "ALL PRIVILEGES";
            };
          }
        ];
      };
```

### Expected behaviour

bookstack running properly.

### Relevant log output

```console
❯ journalctl -feu phpfpm-bookstack.service
Jul 04 03:39:07 bookstack systemd[1]: Starting PHP FastCGI Process Manager service for pool bookstack...
Jul 04 03:39:07 bookstack php-fpm[432]: [NOTICE] fpm is running, pid 432
Jul 04 03:39:07 bookstack php-fpm[432]: [NOTICE] ready to handle connections
Jul 04 03:39:07 bookstack php-fpm[432]: [NOTICE] systemd monitor interval set to 10000ms
Jul 04 03:39:07 bookstack systemd[1]: Started PHP FastCGI Process Manager service for pool bookstack.
Jul 04 03:41:47 bookstack php-fpm[432]: [NOTICE] Terminating ...
Jul 04 03:41:47 bookstack systemd[1]: Stopping PHP FastCGI Process Manager service for pool bookstack...
Jul 04 03:41:47 bookstack php-fpm[432]: [NOTICE] exiting, bye-bye!
Jul 04 03:41:47 bookstack systemd[1]: phpfpm-bookstack.service: Deactivated successfully.
Jul 04 03:41:47 bookstack systemd[1]: Stopped PHP FastCGI Process Manager service for pool bookstack.
Jul 04 03:41:47 bookstack systemd[1]: phpfpm-bookstack.service: Consumed 39ms CPU time, 16M memory peak, 19.6M read from disk.
Jul 04 03:41:47 bookstack systemd[1]: Starting PHP FastCGI Process Manager service for pool bookstack...
Jul 04 03:41:47 bookstack php-fpm[687]: [NOTICE] fpm is running, pid 687
Jul 04 03:41:47 bookstack php-fpm[687]: [NOTICE] ready to handle connections
Jul 04 03:41:47 bookstack php-fpm[687]: [NOTICE] systemd monitor interval set to 10000ms
Jul 04 03:41:47 bookstack systemd[1]: Started PHP FastCGI Process Manager service for pool bookstack.
Jul 04 03:43:37 bookstack php-fpm[687]: [NOTICE] Terminating ...
Jul 04 03:43:37 bookstack php-fpm[687]: [NOTICE] exiting, bye-bye!
Jul 04 03:43:37 bookstack systemd[1]: Stopping PHP FastCGI Process Manager service for pool bookstack...
Jul 04 03:43:37 bookstack systemd[1]: phpfpm-bookstack.service: Deactivated successfully.
Jul 04 03:43:37 bookstack systemd[1]: Stopped PHP FastCGI Process Manager service for pool bookstack.
Jul 04 03:43:38 bookstack systemd[1]: Starting PHP FastCGI Process Manager service for pool bookstack...
Jul 04 03:43:38 bookstack php-fpm[753]: [NOTICE] fpm is running, pid 753
Jul 04 03:43:38 bookstack php-fpm[753]: [NOTICE] ready to handle connections
Jul 04 03:43:38 bookstack php-fpm[753]: [NOTICE] systemd monitor interval set to 10000ms
Jul 04 03:43:38 bookstack systemd[1]: Started PHP FastCGI Process Manager service for pool bookstack.
```

```console
❯ journalctl -feu mysql.service
Jul 04 04:09:29 bookstack systemd[1]: Starting MySQL Server...
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] Starting MariaDB 10.11.13-MariaDB source revision 8fb09426b98583916ccfd4f8c49741adc115bac3 server_uid FhbW2WaTNcZeEXNhaG15TwGhUoM= as process 2065
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Warning] WSREP: Failed to guess base node address. Set it explicitly via wsrep_node_address.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Warning] WSREP: Failed to guess base node address. Set it explicitly via wsrep_node_address.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Warning] WSREP: Guessing address for incoming client connections failed. Try setting wsrep_node_incoming_address explicitly.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] WSREP: Node addr:
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Compressed tables use zlib 1.3.1
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Number of transaction pools: 1
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Using AVX512 instructions
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Warning] mysqld: io_uring_queue_init() failed with ENOMEM: try larger memory locked limit, ulimit -l, or https://mariadb.com/kb/en/systemd/#configuring-limitmemlock under systemd (200704 bytes required)
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Warning] InnoDB: liburing disabled: falling back to innodb_use_native_aio=OFF
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: innodb_buffer_pool_size_max=128m, innodb_buffer_pool_size=128m
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Initialized memory pressure event listener
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Completed initialization of buffer pool
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Buffered log writes (block size=512 bytes)
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: End of log at LSN=4716131
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: 128 rollback segments are active.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Setting file './ibtmp1' size to 12.000MiB. Physically writing the file full; Please wait ...
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: File './ibtmp1' size is now 12.000MiB.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: log sequence number 4716131; transaction id 4743
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Loading buffer pool(s) from /var/lib/data/bookstack/mysql/ib_buffer_pool
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] Plugin 'FEEDBACK' is disabled.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] InnoDB: Buffer pool(s) load completed at 250704  4:09:29
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] Server socket created on IP: '0.0.0.0'.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] Server socket created on IP: '::'.
Jul 04 04:09:29 bookstack mysql-start[2065]: 2025-07-04  4:09:29 0 [Note] /nix/store/z5lmh4g28xxbdjc6zsblajw91fnmjd8d-mariadb-server-10.11.13/bin/mysqld: ready for connections.
Jul 04 04:09:29 bookstack mysql-start[2065]: Version: '10.11.13-MariaDB'  socket: '/run/mysqld/mysqld.sock'  port: 3306  MariaDB Server
Jul 04 04:09:29 bookstack systemd[1]: Started MySQL Server.

```

```console
❯ journalctl -feu bookstack-setup.service
Jul 04 04:10:18 bookstack systemd[1]: Starting bookstack-setup.service...
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2158]:    INFO  Clearing cached bootstrap files.
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2158]:   cache .......................................................... 7.90ms DONE
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2158]:   compiled ....................................................... 0.42ms DONE
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2158]:   config ......................................................... 0.27ms DONE
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2158]:   events ......................................................... 0.18ms DONE
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2158]:   routes ......................................................... 0.26ms DONE
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2158]:   views .......................................................... 7.85ms DONE
Jul 04 04:10:18 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2161]: rm: cannot remove '/var/lib/data/bookstack/cache/*.php': No such file or directory
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2162]:    INFO  Discovering packages.
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2162]:   laravel/socialite ..................................................... DONE
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2162]:   laravel/tinker ........................................................ DONE
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2162]:   nesbot/carbon ......................................................... DONE
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2162]:   nunomaduro/termwind ................................................... DONE
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2162]:   socialiteproviders/manager ............................................ DONE
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2165]:    INFO  Nothing to migrate.
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2168]:    INFO  Blade templates cached successfully.
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2171]:    INFO  Routes cached successfully.
Jul 04 04:10:19 bookstack v1nrbycaa06ryc60dypxkxvnw3cpifqj-bookstack-maintenance.sh[2174]:    INFO  Configuration cached successfully.
Jul 04 04:10:19 bookstack systemd[1]: Finished bookstack-setup.service.

```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5-1-bpo12-pve, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/234papqmchlh17qnayx3flpv6h9z7gqj-h2bn031b0fj0ymv9v7bv5rcdjx58y2l9-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/422234
