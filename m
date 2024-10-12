From: "4r7if3x" <4r7if3x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TopHat Gnome Extension's Settings
Date: Sat, 12 Oct 2024 19:59:26 +0000
Message-ID: <348142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348142
X-GitHub-Login: 4r7if3x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The settings of extension tophat@fflewddur.github.io had an error:
```
Error: Requiring Clutter, version none: Typelib file for namespace 'Clutter' (any version) not found

Stack trace:
  require@resource:///org/gnome/gjs/modules/esm/gi.js:16:28
  @gi://Clutter/:3:25
  _init/GLib.MainLoop.prototype.runAsync/</<@resource:///org/gnome/gjs/modules/core/overrides/GLib.js:266:34
```
### Steps To Reproduce

1. Have the Gnome extension and its dependencies installed by the Home Manager:

    ```nix
    home.packages = with pkgs; [
      clutter # AND/OR clutter-gtk OR Neither
      gnomeExtensions.tophat
    ];
    ```
2. Enabling the extension via Extensions app.
3. Opening the extension settings via either the Extensions app or by opening the stats details in the top bar and clicking on the settings icon.

### Expected behavior

The extension settings to be opened, so preferences could be applied.

### Screenshots

  [1]: Extension Settings Window
![image](https://github.com/user-attachments/assets/25da7943-b43a-49ec-b46c-bd1de2785000)

### Additional context

I probably could directly set my desired settings via `gsettings` command or "dconf Editor" app, but that's not the point here.

### Notify maintainers

@honnip @fflewddur

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.53, NixOS, 24.11 (Vicuna), 24.11.20241004.bc947f5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/sdzpqjwx7pdx6lsq6llyfqqf7hspp83c-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348142
