From: "deividaspetraitis" <deividaspetraitis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: synology-drive-client: error while loading shared libraries: libxcb.so.1
Date: Tue, 02 Jul 2024 14:05:12 +0000
Message-ID: <324055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324055
X-GitHub-Login: deividaspetraitis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Synology dirve client is not longer working. Not sure since which version it broken to be honest.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Add ` pkgs.synology-drive-client` to `home.packages`
2. Run `synology-drive` in terminal
3. Will produce following errors:
```
❯ synology-drive
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
debug.message: Cannot find path by key "user_cloud_station_app_path"
debug.message: Cannot find path by key "user_cloud_station_data_path"
debug.message: Cannot find path by key "user_cloud_station_working_dir_path"
debug.message: Cannot find path by key "user_cloud_station_drive_ui_path"
~/nix-config on main !3 ?2 ❯ /home/deividas/.SynologyDrive/SynologyDrive.app/bin/cloud-drive-ui: error while loading shared libraries: libxcb.so.1: cannot open shared object file: No such file or directory             ≡ at 16:58:32

```
### Expected behavior
Should launch synology client UI.

### Notify maintainers
@jcouyang, @MoritzBoehme

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.4, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/324055
