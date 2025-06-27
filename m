From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: juno-theme: GTK4 Apps fail to find theme
Date: Fri, 27 Jun 2025 13:53:58 +0000
Message-ID: <420537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420537
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I have Juno theme configured via
```
 gtk = {
    enable = true;
    theme = {
      name = "Juno";
      package = pkgs.juno-theme;
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
  };
```
which creates `~/.config/gtk-4.0/gtk.css` with following content
```
/**
 * GTK 4 reads the theme configured by gtk-theme-name, but ignores it.
 * It does however respect user CSS, so import the theme from here.
**/
@import url("file:///nix/store/sh68hyi93aaj4ra0gnaz8fhs6y2gjs0d-juno-0.0.1/share/themes/Juno/gtk-4.0/gtk.css");
```
However, the specified directory does not contain a gtk-4.0 subdirectory:
```
[~] <> * ls -lh /nix/store/sh68hyi93aaj4ra0gnaz8fhs6y2gjs0d-juno-0.0.1/share/themes/Juno/
total 52K
dr-xr-xr-x 2 root root  20K  1. Jan 1970  assets
dr-xr-xr-x 4 root root 4,0K  1. Jan 1970  cinnamon
dr-xr-xr-x 3 root root 4,0K  1. Jan 1970  gnome-shell
dr-xr-xr-x 4 root root 4,0K  1. Jan 1970  gtk-2.0
dr-xr-xr-x 2 root root 4,0K  1. Jan 1970  gtk-3.0
-r-xr-xr-x 3 root root  229  1. Jan 1970  index.theme
dr-xr-xr-x 2 root root 4,0K  1. Jan 1970  metacity-1
dr-xr-xr-x 2 root root 4,0K  1. Jan 1970  xfwm4
```
which causes GTK4 Programs (e.g. `pavucontrol`) to fail to load the theme
```
[~] <> * pavucontrol

(pavucontrol:12019): Gtk-WARNING **: 15:50:17.021: Theme parser error: gtk.css:5:1-112: Failed to import: Error opening file /nix/store/sh68hyi93aaj4ra0gnaz8fhs6y2gjs0d-juno-0.0.1/share/themes/Juno/gtk-4.0/gtk.css: No such file or directory
```
### Steps to reproduce

1. Add gtk config mentioned above and pavucontrol package
2. Start pavucontrol, see default theme (instead of Juno)

### Expected behaviour

I'd expect the folder to contain the gtk-4.0 subfolder and pavucontrol to find the theme

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.33, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

### Notify maintainers

@gvolpe

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/420537
