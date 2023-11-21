From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11 with linuxPackages_latest
Date: Tue, 21 Nov 2023 20:28:22 +0000
Message-ID: <269037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269037
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build nvidia-x11 with the `linuxPackages_latest` kernel

### Build log
https://gist.github.com/drakon64/1aa3dce8e014438b83a11694b3a3be72

### Additional context

- Occurs with both the proprietary module and the open module (log is for the open module)
- Cannot reproduce with the default Linux kernel
- Build command: `nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=live.nix`
- Configuration file: https://github.com/drakon64/nixos-config/blob/82488a6ea7acb27b3ca93eeb2ae0051cb8444950/live.nix

### Notify maintainers

@jonringer @Kiskae

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
adamc@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.05 (Stoat), 23.05.4873.8e5e424b1c05`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(adamc): `""`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269037
