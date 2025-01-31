From: "nicdumz" <nicdumz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/loki: safer defaults
Date: Fri, 31 Jan 2025 14:15:06 +0000
Message-ID: <378277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378277
X-GitHub-Login: nicdumz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Greetings, maintainers.

I would have two improvements suggestions for the `loki` module:

## Do not bind to all addresses by default

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/monitoring/loki.nix defaults to Loki's upstream default to bind on all local addresses / interfaces. (upstream [documents `server` option:](https://grafana.com/docs/loki/latest/configure/#server) as `[http_listen_address: <string> | default = ""]`).

This is not the safest of defaults as it binds to /all/ interfaces on a host, e.g. if you run Loki on a router it will default to binding to Wan ports as well which may not be desired.

I would recommend defaulting to a local localhost bind (`server.http_listen_address = "127.0.0.1";`) which is conservative, but is /generally/ the default that nixos modules employ.

Could we offer a configuration option, defaulting to "127.0.0.1"?

## Do not report stats by default

Loki defaults to reporting usage statistics by default to https://stats.grafana.org, see https://grafana.com/docs/loki/latest/configure/#analytics . While some users might want to opt into analytics reporting, I believe that we should default to analytics disabled (`analytics.reporting_enabled = false;`), just to err on the safe / privacy conscious side of our users.

Similarly, there could be a module option available to opt-in.

### Steps to reproduce

On a host with loki enabled:
```shell
$ netstat -lntp
Active Internet connections (only servers)
Proto Recv-Q Send-Q Local Address           Foreign Address         State       PID/Program name    
...
tcp6       0      0 :::3100                 :::*                    LISTEN      161347/loki
```
### Expected behaviour

Ideally we would want loki to listen to `127.0.0.1` by default.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I would consider contributing a PR to fix this.

Would we be happy with something like:
```nix
let
  defaultConfig = {
    server.http_listen_address = cfg.listenAddress;
    server.http_listen_port = cfg.port;
    analytics.reporting_enabled = cfg.analyticsReporting;
  };
  configurationWithDefaults = recursiveUpdate defaultConfig cfg.configuration;
in
 # ... use configurationWithDefaults instead of cfg.configuration in existing code
```
?

Thanks.

### System metadata

N/A

### Notify maintainers

@WilliButz @globin @mmahut @emilylange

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378277
