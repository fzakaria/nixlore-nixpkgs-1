From: "brainrake" <brainrake@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoneminder database name is not configured correctly
Date: Wed, 03 Jan 2024 21:43:21 +0000
Message-ID: <278581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278581
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Zoneminder NixOS module doesn't set database name correctly. Setting a non-default value makes zoneminder crash on startup while trying to access the database with the default name.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable and configure zoneminder service.
2. Set `services.zoneminder.database.name` to `zoneminder`.
3. Start the NixOS configuration.
4. See the error in the logs:

```
[...] zoneminder-pre-start[8298]: ERROR 1044 (42000) at line 20: Access denied for user 'zoneminder'@'localhost' to database 'zm'
```

### Expected behavior
Zoneminder should start and use the configured database.

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 24.05 (Uakari), 24.05.20231227.cfc3698`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```
nixpkgs revision: cfc3698c31b1fb9cdcf10f36c9643460264d0ca8

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/278581
