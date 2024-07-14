From: "ItsDrike" <ItsDrike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hp-toolbox missing python-dbus
Date: Sun, 14 Jul 2024 14:55:12 +0000
Message-ID: <327132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327132
X-GitHub-Login: ItsDrike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using the `hplip` package, however, when attempting to run `hp-toolbox` command, it fails with: error: `dbus failed to load (python-dbus ver. 0.80+ required). Exiting...`

This indicates that the python dependency `python-dbus` is probably missing. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#hplip`
2. `hp-toolbox`

### Expected behavior
No error

### Additional context
Full output from running the `hp-toolbox` command:

```
HP Linux Imaging and Printing System (ver. 3.23.8)
HP Device Manager ver. 15.0

Copyright (c) 2001-18 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

/nix/store/l6j4xpprrhrpaxh6diz3yfrf7xzcg0yf-hplip-3.23.8/share/hplip/ui5/devmgr_ext.py:15: SyntaxWarning: "is not" with a literal. Did you mean "!="?
  if self.latest_available_version is not "":
/nix/store/l6j4xpprrhrpaxh6diz3yfrf7xzcg0yf-hplip-3.23.8/share/hplip/ui5/devmgr_ext.py:37: SyntaxWarning: "is not" with a literal. Did you mean "!="?
  if self.latest_available_version is not "":
-
HP Linux Imaging and Printing System (ver. 3.23.8)
System Tray Status Service ver. 2.0

Copyright (c) 2001-18 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

error: dbus failed to load (python-dbus ver. 0.80+ required). Exiting...

HP Linux Imaging and Printing System (ver. 3.23.8)
HPLIP upgrade latest version ver. 1.0

Copyright (c) 2001-18 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

warning: Unable to connect to dbus. Is hp-systray running?
error: dBus initialization error. Exiting.
kf.windowsystem: Could not find any platform plugin
```

### Notify maintainers

@arthsmn 
@ttuegel 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/dk2rpyb6ndvfbf19bkb2plcz5y3k8i5v-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/327132
