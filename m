From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caddy tls internal not working
Date: Sun, 26 Nov 2023 23:22:12 +0000
Message-ID: <270297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270297
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug



### Steps To Reproduce
Steps to reproduce the behavior:

1.
```
{ config, pkgs, ... }:
{
  services.caddy = {
    enable = true;
    virtualHosts."example.org" = {
      extraConfig = ''
        respond "Hello, world!"
        tls internal
      '';
    };
  };
}
```
2.

```
curl -k -i -H "Host: example.org" https://localhost
curl: (35) OpenSSL/3.0.12: error:0A000438:SSL routines::tlsv1 alert internal error
```

### Expected behavior

The command  `curl -k -i -H "Host: example.org" https://localhost` should return "Hello, world!".


### Screenshots

```
journalctl -u caddy
Nov 26 23:49:42 debian12arm systemd[1]: /nix/store/g5pvwdqa0ccyck8w8gvx60kzgr51zxc1-system-units/caddy.service.d/overrides.conf:22: Unknown key name 'RestartSecs' in section 'Service', ignoring.
Nov 26 23:49:43 debian12arm systemd[1]: Starting Caddy...
Nov 26 23:49:43 debian12arm caddy[18756]: {"level":"info","ts":1701038983.2202404,"msg":"using provided configuration","config_file":"/etc/caddy/caddy_config","config_adapter":"caddyfile"}
Nov 26 23:49:43 debian12arm caddy[18756]: {"level":"info","ts":1701038983.2356768,"msg":"warning: \"certutil\" is not available, install \"certutil\" with \"apt install libnss3-tools\" or \"yum install nss-tools\">
Nov 26 23:49:43 debian12arm caddy[18756]: {"level":"info","ts":1701038983.2357092,"msg":"define JAVA_HOME environment variable to use the Java trust"}
Nov 26 23:49:43 debian12arm caddy[18756]: {"level":"error","ts":1701038983.2357378,"logger":"pki.ca.local","msg":"failed to install root certificate","error":"install is not supported on this system","certificate_>
Nov 26 23:49:43 debian12arm systemd[1]: Started Caddy.
```

### Notify maintainers

cc @fpletz @flokli @andir @Mic92 ?

### Metadata

```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231124.5a09cb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270297
