From: "johanno" <johanno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openrazer-daemon fails to start on unstable (ImportError: cannot import name GLib, introspection typelib not found)
Date: Fri, 10 May 2024 20:46:11 +0000
Message-ID: <310674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310674
X-GitHub-Login: johanno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
 journalctl -xe
Mai 10 22:34:04 nixos openrazer-daemon[9415]:   File "/nix/store/s8vsc4p2cyqc2kim2cjvvl85d9fdz54x-python3.11-openrazer-daemon-3.8.0/bin/.openrazer-daemon-wrapped", line 13, in <module>
Mai 10 22:34:04 nixos openrazer-daemon[9415]:     from openrazer_daemon.daemon import RazerDaemon, __version__
Mai 10 22:34:04 nixos openrazer-daemon[9415]:   File "/nix/store/s8vsc4p2cyqc2kim2cjvvl85d9fdz54x-python3.11-openrazer-daemon-3.8.0/lib/python3.11/site-packages/openrazer_daemon/daemon.py", line 20, in <module>
Mai 10 22:34:04 nixos openrazer-daemon[9415]:     from gi.repository import GLib
Mai 10 22:34:04 nixos openrazer-daemon[9415]:   File "/nix/store/40cddha2iiqzbqd6dpal3rlrgvb4p0yc-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/importer.py", line 133, in create_module
Mai 10 22:34:04 nixos openrazer-daemon[9415]:     raise ImportError('cannot import name %s, '
Mai 10 22:34:04 nixos openrazer-daemon[9415]: ImportError: cannot import name GLib, introspection typelib not found
Mai 10 22:34:04 nixos systemd[1838]: openrazer-daemon.service: Main process exited, code=exited, status=1/FAILURE
```
### Steps To Reproduce
Steps to reproduce the behavior:
1.
 ```
nixpkgs.config = {
    allowUnfree = true;
    nixpkgs.config.packageOverrides = pkgs: {
    };
    packageOverrides = pkgs: {
      stable = import <nixos-stable> {config = config.nixpkgs.config;};
      unstable = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") { config = config.nixpkgs.config; };
    };
  };

  hardware.openrazer.enable = true;
  hardware.openrazer.users = ["johanno"];

  boot.kernelPackages = pkgs.unstable.linuxPackages;

  nixpkgs.overlays = [
    (final: prev: {
      openrazer-daemon = pkgs.unstable.openrazer-daemon;
    })
  ];
```
3.
```
systemctl --user restart openrazer-daemon.service 
Job for openrazer-daemon.service failed because the control process exited with error code.
See "systemctl --user status openrazer-daemon.service" and "journalctl --user -xeu openrazer-daemon.service" for details.
```
### Expected behavior
The daemon should start like it did before.  My last generation that worked with this configuration.nix: (114          2024-05-03 17:59:06  23.11.5541.56528ee42526  6.6.29 )

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@babbaj

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
- system: `"x86_64-linux"`
 - host os: `Linux 6.6.29, NixOS, 23.11 (Tapir), 23.11.5541.56528ee42526`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/310674
