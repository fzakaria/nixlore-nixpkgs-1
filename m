From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gittyup: "Open repository" not working in KDE Plasma 6
Date: Thu, 14 Mar 2024 08:02:57 +0000
Message-ID: <295814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295814
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In [Gittyup](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/version-management/gittyup/default.nix) with KDE Plasma 6 you'll get an error `Unable to create KIO worker. Unknown protocol 'file'.` when trying to open a repository.

### Steps To Reproduce

Steps to reproduce the behavior:
1. Use plasma6 with `services.desktopManager.plasma6.enable = true;` (Wayland or X11 doesn't matter) in nixos-unstable
2. Press `Ctrl + O` in Gittyup to open a repository
3. See error dialog `Unable to create KIO worker. Unknown protocol 'file'.`

### Expected behavior

Directory picker allows choosing directory.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/1798101/3d30db76-eb22-4573-ae0c-2c72a0e7868b)

### Logs
```
kf.kio.core: couldn't create worker: "Unknown protocol 'file'."
kf.kio.widgets.kdirmodel: protocol mismatch: "file" vs ""
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "Select Folder" msgid_plural: "" msgctxt: "@title:window"
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "New Folder..." msgid_plural: "" msgctxt: "@action:button"
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "New Folder..." msgid_plural: "" msgctxt: "@action:inmenu"
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "Move to Trash" msgid_plural: "" msgctxt: "@action:inmenu"
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "Delete" msgid_plural: "" msgctxt: "@action:inmenu"
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "Show Hidden Folders" msgid_plural: "" msgctxt: "@option:check"
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "Properties" msgid_plural: "" msgctxt: "@action:inmenu"
kf.kio.core: couldn't create worker: "Unknown protocol 'file'."
kf.kio.core: "Unable to create KIO worker. Unknown protocol 'file'."
kf.kio.core: couldn't create worker: "Unknown protocol 'file'."
kf.kio.core: couldn't create worker: "Unknown protocol 'file'."
kf.kio.core: couldn't create worker: "Unknown protocol 'file'."
kf.kio.core: couldn't create worker: "Unknown protocol 'file'."
```
### Notify maintainers

No maintainers. 😅
@thiagokokada removed himself.
Maybe @zendo?

@K900, is this something you want to get involved in?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05.20240312.0ad13a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/run/current-system/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295814
