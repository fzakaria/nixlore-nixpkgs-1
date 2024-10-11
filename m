From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Expose desktop item(s) for packages which have them
Date: Fri, 11 Oct 2024 03:26:10 +0000
Message-ID: <347835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347835
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Many derivations use [`makeDesktopItem`](https://nixos.org/manual/nixpkgs/stable/#trivial-builder-makeDesktopItem) to create XDG desktop files. The results sometimes have to be referenced elsewhere in the configuration, such as in `xdg.mime.defaultApplications` ([example](https://gitlab.com/engmark/root/-/commit/7db41af90baf3208b2afbac158e22ac98de578ae)). In these cases it would be good to be able to refer to the desktop files directly, rather than having to build, switch, then look through `[store path]/share/applications`, and finally hard-code the filename in the configuration. For some packages this is already possible, such as `config.programs.firefox.package.desktopItem.name` and `pkgs.element-desktop.desktopItem.name`, but when the `.desktop` file is copied straight from the source repository, there is no easy way to refer to them in Nix expressions after build.

## Open questions

### How should desktop items be exposed?

Some options:

- `pkgs.NAME.desktopItems`
- `pkgs.NAME.meta.desktopItems`
- `pkgs.NAME.outputs.desktopItems`

### What should the structure be?

`makeDesktopItem` doesn't expose the full path of the desktop item as a single property, but does expose the name of the file as `name` and the path inside the package as `destination`. Can we create just those two (or even just `destination`), or do we want to keep all the properties of `makeDesktopItem`? With just `destination` we can construct the absolute path to a desktop file as `"${pkgs.<name>.desktopItem}${pkgs.<name>.desktopItem.destination}"`.

## Packages which need their desktop items exposed

- [ ] `alacritty`
- [ ] `calibre`
- [ ] `darktable`
- [ ] `digikam`
- [x] `discord`
- [ ] `element-desktop`
- [ ] `emacs`
- [ ] `evince`
- [ ] `feh`
- [ ] `file-roller`
- [ ] `firefox`
- [ ] `gimp`
- [ ] `gnome-characters`
- [ ] `gnome-contacts`
- [ ] `gnome-text-editor`
- [ ] `idea-oss`
- [ ] `inkscape`
- [ ] `keepassxc`
- [ ] `kitty`
- [ ] `libreoffice` Calc, Impress, Writer
- [ ] `mcomix`
- [ ] `mpv` (Not sure how to do this. It looks like `mpv.desktop` is created as part of the package build, not using `makeDesktopItem`.)
- [ ] `nautilus`
- [ ] `obsidian`
- [ ] `onlyoffice-desktopeditors`
- [ ] `qbittorrent`
- [ ] `telegram-desktop`
- [ ] `thunderbird`
- [ ] `ungoogled-chromium`
- [ ] `vlc`
- [ ] `xournalpp`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/347835
