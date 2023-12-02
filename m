From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Librewolf 120.0-1 remote does not work
Date: Sat, 02 Dec 2023 03:07:41 +0000
Message-ID: <271582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271582
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since Librewolf was updated to 120.0-1 in 64282d466bc02218e88d2fa25bf7349c4cc7d715, the remote seems to have stopped working correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git checkout 64282d466bc02218e88d2fa25bf7349c4cc7d715`
2. `nix run .#librewolf -- -P "default" &`
3. `nix run .#librewolf -- -P "default"`

The last command should hang for a few seconds, printing the following terminal output (new as of 120):
```
JavaScript error: resource://gre/modules/XULStore.sys.mjs, line 60: Error: Can't find profile directory.
JavaScript error: resource://gre/modules/XULStore.sys.mjs, line 60: Error: Can't find profile directory.
JavaScript error: resource://gre/modules/XULStore.sys.mjs, line 60: Error: Can't find profile directory.
JavaScript error: resource://gre/modules/XULStore.sys.mjs, line 60: Error: Can't find profile directory.
JavaScript error: resource://gre/modules/XULStore.sys.mjs, line 60: Error: Can't find profile directory.
```

And then the following message is displayed:
> LibreWolf is already running, but is not responding. To use LibreWolf, you must first close the existing LibreWolf process, restart your device, or use a different profile.

### Expected behavior
A new window should be opened after executing the second command.

### Screenshots
![Screenshot showing the message "LibreWolf is already running, but is not responding. To use LibreWolf, you must first close the existing LibreWolf process, restart your device, or use a different profile."](https://github.com/NixOS/nixpkgs/assets/938744/65a87bc1-1db6-4699-ad79-7d55cb6f2340)

### Additional context
The dbus service still seems to appear, so my best guess is that the problem is on either side of the equation. I'm still trying to work out what exactly is going wrong.

If anyone has an idea of how I might debug this further, or has a hunch for what's wrong, please let me know.

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.3, NixOS, 24.05 (Uakari), 24.05.20231201.a66c1d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(john): `""`
 - nixpkgs: `/nix/store/41v9nwqyyw2knscqs3sj86r2vp1ffpd0-source`
 ```

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271582
