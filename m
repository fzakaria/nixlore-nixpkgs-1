From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PrometheusRedisExporter: Missing permission for unix sockets
Date: Sun, 03 Dec 2023 11:58:28 +0000
Message-ID: <271851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271851
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some time ago I tried to add a redis prometheus exporter, but always got `Couldn't connect to redis instance (unix:///run/redis/redis.sock)`, even though the unix socket at this path exists and the exporter should have the right permissions.

Now I found the culprit: The systemd service for prometheus-redis-exporter has `RestrictAddressFamilies` restricted to `AF_INET` and `AF_INET6`. This forbids `AF_UNIX` socket creations, which leads to the error message above.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Listen redis instance (only) on unix socket, no tcp socket.
2. enable services.prometheus.exporters.redis and set extraFlags with `--redis.addr=unix://[path]` as well as ensure the right permissions accordingly.
3. Observe the above error message in the system log, and no data in prometheus/grafana.

To fix, set `systemd.services.prometheus-redis-exporter.serviceConfig.RestrictAddressFamilies = [ "AF_UNIX" ];`.

### Expected behavior
The default redis exporter has permission to connect to unix sockets (restricted by file ACLs).

### Additional context
A similar issue seems to have [plagued](https://github.com/NixOS/nixpkgs/blob/9284581a09a54d23a364ce981d2952f8f41561f4/nixos/modules/services/monitoring/prometheus/exporters/postfix.nix#L80) the postfix prometheus exporter, as they allow AF_UNIX as well.

### Notify maintainers
@eskytthe @srhb @Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61-hardened1, NixOS, 23.11 (Tapir), 23.11.20231201.5de0b32`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `not found`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271851
