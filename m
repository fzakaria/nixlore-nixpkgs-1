From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: normcap broken on GNOME Shell Wayland
Date: Sun, 27 Oct 2024 15:03:27 +0000
Message-ID: <351680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351680
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running normcap from GNOME Shell, the portal screenshot request is rejected by mutter because of “Only the focused app is allowed to show a system access dialog”.

### Steps To Reproduce

1. Install normcap
2. Run `normcap` in `Alt`-`F2`
3. Notice the screenshotting fails due to the error above.

### Expected behavior

User should be prompted to allow the screenshotting and then normcap would do the pink rectangle thingy.

### Additional context

The access dialog is shown correctly when executing it from console – probably because Mutter assigns it to the console window. But then x-d-p will fallback to an empty string as the app id so the permissions will not be applicable to normcap executed through other means.

- Using `Alt`-`F2` we get the following app IDs reported with `systemd.user.services.xdg-desktop-portal.environment.G_MESSAGES_DEBUG = "all";`:

  - `gtk-launch com.github.dynobo.normcap.desktop` → `"gtk-desktop"`
  - `normcap` → `"normcap"`
  - `systemd-run --user normcap` → Nothing is reported (defaults to empty string)
    - ~~it should [get the app id from slice name](https://github.com/flatpak/xdg-desktop-portal/pull/719) but for some reason it does not work when we supply `--slice=app-com.github.dynobo.normcap-foo.slice`~~ it uses the unit name of the unit associated with the process (so it would be `run-xxxxx.service`)
      - Passing `--unit=app-normcap@foo.service` makes the App ID detection work but Shell [complains again](https://gitlab.gnome.org/GNOME/gnome-shell/-/blob/c3cd21cc166989b3cf20b204e93f7a255b9af58c/js/ui/accessDialog.js#L171).

- Starting the normcap through the desktop file via GNOME Shell Activities view uses the desktop ID (`com.github.dynobo.normcap`).

It is possible to work around this by giving the permission to the desired app id manually:
```
flatpak permission-set screenshot screenshot normcap yes
```
### Notify maintainers

Reported by @pbsds

### Metadata

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351680
