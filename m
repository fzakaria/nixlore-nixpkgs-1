From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh-askpass-fullscreen pegs CPU when used
Date: Mon, 06 May 2024 19:07:21 +0000
Message-ID: <309619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309619
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When executing `ssh-askpass-fullscreen` either via the `SSH_ASKPASS` environment variable, or executing it directly results in 100% cpu usage by `ssh-askpass-fullscreen`. This happens in x11 and wayland (using kde plasma 6)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `echo hi | ssh-askpass-fullscreen`
2. Run top in another terminal.
3. Watch CPU fly.

### Expected behavior
I expect to see the full screen popup and not hear the fans whir

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Running from the command line you can see tons of:
```
(ssh-askpass-fullscreen:15096): GdkPixbuf-CRITICAL **: 12:59:13.960: gdk_pixbuf_composite_color: assertion 'GDK_IS_PIXBUF (src)' failed
```
printed out.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240506.f9ae6eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/28gbsahwg0xy03rap0c1b8k7ay22yymk-source`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309619
