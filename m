From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option `services.postgresql.enableTCPIP` is confusing, does not allow disabling TCP/IP on localhost
Date: Wed, 02 Oct 2024 21:36:02 +0000
Message-ID: <346013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346013
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The setting [services.postgresql.enableTCPIP](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=++++services.postgresql.enableTCPIP) is described as:

> Whether PostgreSQL should listen on all network interfaces. If disabled, the database can only be accessed via its Unix domain socket or via TCP connections to localhost.

and it's behavior coded as:

> `listen_addresses = if cfg.enableTCPIP then "*" else "localhost";`

This is confusing, as a security minded user may want to disable TCP/IP entirely, even for localhost.

[nixos/modules/services/databases/postgresql.nix](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/nixos/modules/services/databases/postgresql.nix) does not define any other option to change the value of `listen_addresses`.

Users therefore have to force the value of the underlying setting using `services.postgresql.settings.listen_addresses = lib.mkForce "";`.

### Steps To Reproduce

Configure PostgreSQL:
```
services.postgresql = {
    enable = true;
    ensureDatabases = [ "mydatabase" ];
    enableTCPIP = false;
  };
```

Observe in the logs using `journalctl -u postgresql.service` that PostgreSQL starts listening on TCP/IP despite the option set to `false`:

```
... LOG: listening on IPv6 address "::1", port 5432
... LOG:  listening on IPv4 address "127.0.0.1", port 5432
... LOG:  listening on Unix socket "/run/postgresql/.s.PGSQL.5432"
```

### Expected behavior

Setting `services.postgresql.enableTCPIP = false` sets `services.postgresql.settings.listen_addresses = "";`, which disables TCP/IP on PostgreSQL. The database does not open any TCP/IP port.

### Notify maintainers

@thoughtpolice @danbst

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346013
