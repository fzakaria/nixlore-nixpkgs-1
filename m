From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `xdg-desktop-portal.service` started without required environment variables on login
Date: Sun, 07 Jan 2024 18:59:04 +0000
Message-ID: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Calling the `org.freedesktop.portal.OpenURI.OpenFile` method the xdg-desktop-portal with `gdbus` (either directly or through `xdg-open` which uses it to open files) always fails with reason 2 ("The user interaction was ended in some other way", see [docs](https://flatpak.github.io/xdg-desktop-portal/docs/doc-org.freedesktop.portal.Request.html#org-freedesktop-portal-request-response)).

When setting the `ask` option to `true` (see [docs](https://flatpak.github.io/xdg-desktop-portal/docs/doc-org.freedesktop.portal.OpenURI.html#org-freedesktop-portal-openuri-openfile)), no dialog is opened in which to choose an app (unlike with `org.freedesktop.portal.OpenURI.OpenURI`, where a dialog is openend and choosing an app opens the URI in that app). The same response is returned.

My DE is GNOME 45 (from nixos-unstable) running a Wayland session.

### Steps To Reproduce
Steps to reproduce the behavior:
0. Be running a Wayland session of GNOME 45
1. Start `dbus-monitor` to monitor requests and responses
2. Run `gdbus call --session --dest org.freedesktop.portal.Desktop --object-path /org/freedesktop/portal/desktop --method org.freedesktop.portal.OpenURI.OpenFile --timeout 5 '' 3 '{}' < <path-to-a-html-file>`
3. Observe how the browser (in my case firefox) isn't being opened, even though it is available for the OpenURI call
4. Observe the response singal of `(uint32 2, array [])` in the `dbus-monitor` output

### Expected behavior
The dbus call to `org.freedesktop.portal.OpenURI.OpenFile` via `gdbus` succeeds and causes the file to be opened in the appropriate app (in the case of a html file, the default browser). Calling the dbus method with the `ask` option set to `true` opens a picker dialog in which an app can be chosen.

`xdg-open <html-file>` succeeds and opens the default browser with the given file.

### Additional context
Very likely related to https://github.com/NixOS/nixpkgs/issues/189851. Not sure though if this is quite the same issue, but both issues have something to do with the desktop portal. If you believe this to be the same issue, feel free to close (apologies in that case).

### Notify maintainers

@edolstra
@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.8, NixOS, 24.05 (Uakari), 24.05.20240102.bd645e8`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/279434
