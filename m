From: "chermnyx" <chermnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Overriden default shortcuts may stop working after relogin
Date: Thu, 18 Apr 2024 18:46:19 +0000
Message-ID: <305119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305119
X-GitHub-Login: chermnyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After overriding default shortcuts for kde applications and restarting plasma session, shortcuts are getting broken. One of the following things happens:
1. The modified shortcuts are being reset to the default ones
2. The modified shortcuts are getting disabled

This is also reported at https://bugs.kde.org/show_bug.cgi?id=484884 

The issue https://github.com/NixOS/nixpkgs/issues/106796 might be related

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open "Shortcuts" page in system settings
2. Disable "Print" shortcut for opening spectacle
3. Set "Print" shortcut to capture a rectangular region
4. Logout and relogin into plasma session

### Expected behavior
The shortcuts should work as configured

### Screenshots

Duplicated Spectacle entry after relogin
![image](https://github.com/NixOS/nixpkgs/assets/27727194/324b69f0-dddb-4411-b45d-c6c0efd939e0)


### Logs

```console
Apr 18 23:41:01 laptop systemd[2629]: Starting KDE Global Shortcuts Server...
Apr 18 23:41:01 laptop systemd[2629]: Started KDE Global Shortcuts Server.
Apr 18 23:41:03 laptop kwin_wayland[42319]: kf.globalaccel.kglobalacceld: Shortcut found twice in kglobalshortcutsrc. QKeySequence("Meta+Shift+Print")
Apr 18 23:41:03 laptop kwin_wayland[42319]: kf.globalaccel.kglobalacceld: Shortcut found twice in kglobalshortcutsrc. QKeySequence("Print")
Apr 18 23:41:03 laptop kwin_wayland[42319]: kf.globalaccel.kglobalacceld: Shortcut found twice in kglobalshortcutsrc. QKeySequence("Meta+Shift+S")
Apr 18 23:41:05 laptop kded6[42476]: QDBusObjectPath: invalid path "/modules/plasma-session-shortcuts"
Apr 18 23:41:05 laptop kded6[42476]: kf.dbusaddons: The kded module name "plasma-session-shortcuts" is invalid!
```


### Notify maintainers

@NixOS/qt-kde

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.27-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240418.2948912`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/d39a5pl04wx8d650rzalrsdf6d11h74x-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305119
