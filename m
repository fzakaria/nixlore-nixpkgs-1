From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zed-editor: Bus error (core dumped)
Date: Thu, 16 May 2024 17:20:31 +0000
Message-ID: <312266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312266
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When i start zed-editor from nixpkgs unstable, i get this window and few seconds later, the program crashes.

![Screenshot from 2024-05-16 19 11 00](https://github.com/NixOS/nixpkgs/assets/91113/80a7c63a-5b7d-4d7d-b08a-21039c004cad)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs=channel:nixos-unstable -p zed-editor`
2. `zed`
3.  >Bus error (core dumped)

### Expected behavior
Usable program, not crash.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Full terminal output:

```
[nix-shell:~]$ zed 
[2024-05-16T19:09:28+02:00 ERROR util] crates/settings/src/settings_file.rs:76: EOF while parsing a value at line 1 column 0
[2024-05-16T19:09:28+02:00 ERROR util] crates/zed/src/zed.rs:661: EOF while parsing a value at line 1 column 0
[2024-05-16T19:09:28+02:00 ERROR util] crates/zed/src/main.rs:848: Is a directory (os error 21)
[2024-05-16 19:09:28.622] [MANGOHUD] [error] [overlay_params.cpp:816] Unknown option 'io_stats'
[2024-05-16T19:09:31+02:00 ERROR auto_update] auto-update failed: error:error deserializing release

Caused by:
    expected value at line 1 column 1
Bus error (core dumped)
```

Package has version 0.134.4 and a new version was released yesterday. Maybe the updates changes something.

### Notify maintainers

@GaetanLepage

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.9, NixOS, 23.11 (Tapir), 23.11.7016.8be0d8a1ed4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312266
