From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.prometheus.exporters.restic: Can not handle resticConfigFile that is a secret
Date: Mon, 23 Jun 2025 16:12:26 +0000
Message-ID: <419312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419312
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The prometheus restic exporter allows passing an `rcloneConfigFile`, which is great for my use case because my rclone-to-storj config is based on that; the config file needs to live in agenix secrets because it contains passwords that I can't easily specify on the environment for my backup's configuration. Unfortunately, the exporter's `DynamicUser` nature conflicts with my desire to run it like that:

* The config file can not chown'ed to the exporter's user due to `DynamicUser`
* The config file can not be loaded as a credential (which I would prefer) due to the ["absolute path" requirement on the `rcloneConfigFile` option](https://github.com/NixOS/nixpkgs/blob/4206c4cb56751df534751b058295ea61357bbbaa/nixos/modules/services/monitoring/prometheus/exporters/restic.nix#L115)

### Steps to reproduce

1. Make an agenix secret `config.age.secrets.backup-restic-rclone-config`

2. Set up the exporter:
```nix
            services.prometheus.exporters.restic = {
              enable = true;
              inherit (promConfig) passwordFile repository;
              rcloneConfigFile = config.age.secrets.backup-restic-rclone-config.path;
            };
```

3. Roll this out
4. Observe that the exporter can't start because it isn't allowed to read the file (see log)

### Expected behaviour

prometheus-restic-exporter reads the file and starts up

### Screenshots

_No response_

### Relevant log output

```console
Jun 23 11:03:55 gloria prometheus-restic-exporter-start[1925334]: 2025-06-23 11:03:55 INFO     Starting Restic Prometheus Exporter
Jun 23 11:03:55 gloria prometheus-restic-exporter-start[1925334]: 2025-06-23 11:03:55 INFO     It could take a while if the repository is remote
Jun 23 11:03:55 gloria prometheus-restic-exporter-start[1925334]: 2025-06-23 11:03:55 ERROR    Unable to collect metrics from Restic. Exception: Error executing restic snapshot command: rclone: 2025/06/23 11:03:55 CRITICAL: Failed to load config file "/run/agenix/backup-restic-rclone-config": open /run/agenix/backup-restic-rclone-config: permission denied {"message_type":"exit_error","code":1,"message":"Fatal: unable to open repository at rclone:storj:gloria-restic: error talking HTTP to rclone: exit status 1"}  Exit code: 1
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/asf/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/asf/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/asf/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/asf/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4jrqnz953az96zbap430zqd0dlrm5z0b-lix-2.93.0/share`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers

@MinerSebas - hope it's ok to tag you, too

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
GitHub: https://github.com/NixOS/nixpkgs/issues/419312
