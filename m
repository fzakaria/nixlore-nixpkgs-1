From: "kr-nn" <kr-nn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/postgresql: Regression for syscall filters
Date: Thu, 27 Feb 2025 17:41:16 +0000
Message-ID: <385603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385603
X-GitHub-Login: kr-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

when using some 3rd party solutions for backups (wal-g for ex)
the `~@privileged` syscall filter blocks wal-push
https://github.com/NixOS/nixpkgs/pull/344925

### Steps to reproduce

```nix
services.postgresql.settings.archive_command = "/run/current-system/sw/bin/wal-g --confi
g /run/agenix/walg-config.json wal-push %p"
```
```log
Feb 27 17:23:50 hostname postgres[13014]: [13014] FATAL:  archive command was terminated by signal 31: Bad system call                                                                    
Feb 27 17:23:50 hostname postgres[13014]: [13014] DETAIL:  The failed archive command was: /run/current-system/sw/bin/wal-g --confi
g /run/agenix/walg-config.json wal-push /var/lib/postgresql/16/pg_wal/000000010000000000000049
```

after editting and overrideing with:
`systemctl edit postgresql --runtime`

You can change the SystemCallFilter to remove ~@privilegd to either after @resources or remove it entirely and wal-push will be successful

### Expected behaviour

syscall should not fail when using wal-push

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1, NixOS, 24.11 (Vicuna), 24.11.20250206.f5a32fa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/5bni29qxcvbqygs8asgzd7gf5vvrs6ay-source`

### Notify maintainers

@Ma27 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385603
