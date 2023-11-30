From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix-config.drv` fails to build with nix from master
Date: Thu, 30 Nov 2023 08:30:47 +0000
Message-ID: <271146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271146
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building the system configuration, there is a check for the generated nix config, which seems to use `nix show-config` internally.

This check fails when using `nix.package` with a drv from nix master, as there `nix show-config` creates a hard error and exits with a non zero exit code. The message suggests to use `nix config show` instead

### Steps To Reproduce
Steps to reproduce the behavior:

1. Set `nix.package` to a nix from master. Seems to happen since 2023-11-28 on my CI
2. rebuild the system
3. See it fail, similar to https://github.com/NobbZ/nixos-config/actions/runs/7041136993/job/19163231499#step:6:5473

### Expected behavior

The build of the system suceeds

### Screenshots

Please see the linked build logs instead

https://github.com/NobbZ/nixos-config/actions/runs/7041136993/job/19163231499#step:6:5473

### Additional context

nixos/nix#9477 seems to be the PR that introduced the behaviour on the `nix` side.

### Notify maintainers

* @roberth (only person touching relevant module)
* @thufschmitt (author of the nix PR)

### Metadata

This is the last **known to build** version:

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.9, NixOS, 24.05 (Uakari), 24.05.20231124.5a09cb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.20.0pre20231127_f018048`
 - channels(aroemer): `"nixpkgs-21.11"`
 - channels(nmelzer): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs/channels/nixpkgs`
```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271146
