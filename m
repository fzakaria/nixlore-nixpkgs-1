From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wxPython wxdemo and wxdocs not working
Date: Mon, 18 Dec 2023 17:28:36 +0000
Message-ID: <275229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275229
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wxdemo and wxdocs fail to launch or work properly due to
1. pip missing: `ModuleNotFoundError: No module named 'pip'`
2. GSETTINGS_SCHEMA_DIR not being set: `GLib-GIO-ERROR **: 18:14:24.128: No GSettings schemas are installed on the system`
3. missing wrapGAppsHook?: `GLib-GIO-ERROR **: 18:16:45.507: Settings schema 'org.gtk.Settings.FileChooser' is not installed`

### Steps To Reproduce
Steps to reproduce the behavior:
1. launch wxdemo or wxdocs
2. get the pip error
3. run again in a shell with pip
4. encounter the missing GSettings schemas error
5. correctly set GSETTINGS_SCHEMA_DIR
6. run again
7. encounter 3rd file chooser error

### Expected behavior
I expect to be able to launch either wxdemo or wxdocs, click the button to download `wxPython-demo-4.2.1.tar.gz` and know what happens next.

### Notify maintainers

@mweinelt

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[annaaurora@LenOwO:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.67, NixOS, 24.05 (Uakari), 24.05.20231211.a9bf124`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(annaaurora): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275229
