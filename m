From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sdrpp does not start under Wayland
Date: Sat, 07 Sep 2024 12:32:27 +0000
Message-ID: <340299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340299
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to start `sdrpp` under Wayland from `nix-shell`, it fails to load `libwayland-client` and segfaults.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Be running Wayland, presumably
2. `nix-shell -p sdrpp`
3. `sdrpp`

### Expected behavior
Program should start.

### Screenshots

```
[nix-shell:~]$ sdrpp
[07/09/2024 14:29:21.000] [INFO] SDR++ v1.1.0-unstable-2024-01-22
[07/09/2024 14:29:21.000] [WARN] Root directory /home/sven/.config/sdrpp does not exist, creating it
[07/09/2024 14:29:21.000] [INFO] Loading config
[07/09/2024 14:29:21.000] [WARN] Config file '/home/sven/.config/sdrpp/config.json' does not exist, creating it
[07/09/2024 14:29:21.000] [WARN] ConfigManager locked, waiting...
[07/09/2024 14:29:21.000] [ERROR] Glfw Error 65544: Wayland: Failed to load libwayland-client
Segmentation fault (core dumped)
```

### Additional context
N/A

### Notify maintainers

@sikmir 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.05 (Uakari), 24.05.20240824.2527da1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.5`
 - channels(sven): `""`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/h95427cj0sswxq6k6v9qhhwnimgnhwhp-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340299
