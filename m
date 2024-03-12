From: "ksyx" <ksyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: option i18n.inputMethod.fcitx5.settings.addons produces lowercased true/false in configuration files when boolean typed values are used
Date: Tue, 12 Mar 2024 19:23:54 +0000
Message-ID: <295398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295398
X-GitHub-Login: ksyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With the option value like this,
```nix
settings.addons.classicui.globalSection = {
  # Vertical Candidate List
  "Vertical Candidate List" = false;
  # Use mouse wheel to go to prev or next page
  "WheelForPaging" = false;
  # Font
  "Font" = "\"Sans 10\"";
  # Menu Font
  "MenuFont" = "\"Sans 10\"";
  # Tray Font
  "TrayFont" = "\"Sans Bold 10\"";
  # Tray Label Outline Color
  "TrayOutlineColor" = "#000000";
  # Tray Label Text Color
  "TrayTextColor" = "#ffffff";
  # Prefer Text Icon
  "PreferTextIcon" = true;
  # Show Layout Name In Icon
  "ShowLayoutNameInIcon" = true;
};
```
it produces the following configuration in `classicui.conf`
```
DarkTheme=default-dark
EnableFractionalScale=true
Font="Sans 10"
ForceWaylandDPI=0
MenuFont="Sans 10"
PerScreenDPI=true
PreferTextIcon=true
ShowLayoutNameInIcon=true
Theme=default
TrayFont="Sans Bold 10"
TrayOutlineColor=#000000
TrayTextColor=#ffffff
UseAccentColor=true
UseDarkTheme=false
UseInputMethodLanguageToDisplayText=true
Vertical Candidate List=false
WheelForPaging=false
```

With fcitx5 [accepting](https://github.com/fcitx/fcitx5/blob/f372adada26548e4a931844037b3cfd9ffb58d72/src/lib/fcitx-config/marshallfunction.cpp#L17) only `True` or `False` and [INI Generator](https://github.com/NixOS/nixpkgs/blob/8faabed89bcdfe558af4dace341ff76efe309acc/lib/generators.nix#L43) called [here](https://github.com/NixOS/nixpkgs/blob/ddcd7598b2184008c97e6c9c6a21c5f37590b8d2/nixos/modules/i18n/input-method/fcitx5.nix#L115) converting boolean values into lower cased strings (the only case for `True`/`False` is to Dhall), the options are not recognized when configurations are written in this way, that graphical icons are still shown while PreferTextIcon is set to "true," with no warning or errors while evaluating.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Write configuration as above and build
2. Boolean options do not work

### Expected behavior
Convert boolean values into uppercased string form (`True`/`False`) prior to passing to INI generator, or generate warnings or errors when boolean values are used in the configuration.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/18738953/34f0ce8d-c71c-4fe7-9feb-733265863e02)

### Notify maintainers
@ericsagnes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20231230.9dd7699`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/295398
