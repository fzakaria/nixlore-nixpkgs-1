From: "coreyberla" <coreyberla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xdg-user-dirs-gtk should be a dependency of nautilus
Date: Thu, 03 Oct 2024 03:32:17 +0000
Message-ID: <346054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346054
X-GitHub-Login: coreyberla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
From what I can tell xdg-user-dirs-gtk isn't required for nautilus, it should be.  If possible it would be great if it was installed as early as possible.

See commit https://gitlab.gnome.org/GNOME/nautilus/-/commit/444c8a59aed6bb4f068ca51811b3b8c81eb31134 copy/paste below:

Nautilus has quasi-depended on xdg-user-dirs-gtk, but it
has largely gone unnoticed.  That is, until commit [5c2f5566](https://gitlab.gnome.org/GNOME/nautilus/-/commit/5c2f55663ad257c9c6096754569b5ac603044ef5)
("placessidebar: Reorganize places"), which makes this dependency
very obvious.  Along with updating localization, xdg-user-dirs-gtk
also creates the default bookmarks.  Now that we are treating
the XDG locations as regular bookmarks it's critical that
the user has xdg-user-dirs-gtk installed to create the default
bookmarks.  Ideally, the dependency would be installed as part of
the base install to ensure that it is executed before the
bookmark file is created elsewhere, but that's out of our control.

### Notify maintainers

@jtojnar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346054
