From: "greed-d" <greed-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM Astronau theme: Theme doesn't ship with all the necessary fonts
Date: Wed, 16 Apr 2025 13:38:32 +0000
Message-ID: <399214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399214
X-GitHub-Login: greed-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When changing the theme for SDDM to SDDM Astronaut it changes the theme but font change doesn't follow

### Steps to reproduce

```nix
{ pkgs, ... }:
let
  sddm-astronaut = pkgs.sddm-astronaut.override {
    embeddedTheme = "japanese_aesthetic";
    themeConfig = { background = toString /home/greed/ricing3.png; };
  };
in {
  services.displayManager.sddm = {
    enable = true;
    package = pkgs.kdePackages.sddm;

    theme = "sddm-astronaut-theme";
    extraPackages = [ sddm-astronaut ];

    wayland.enable = true;
  };

  environment.systemPackages = [ sddm-astronaut ];
}
```


### Expected behaviour

Font is changed with theme

![Image](https://github.com/user-attachments/assets/fa63df74-56a9-43d2-9fb8-c44acaba9a5e)

Looks something like this

### Screenshots

![Image](https://github.com/user-attachments/assets/a90ff251-1f4e-4458-8c82-be8a65a8fdca)

For `japanese_aesthetic` theme it should change font too

### Relevant log output

```console
High-DPI autoscaling Enabled
Reading from "/nix/store/kb4328q74bcnz6m8d2dklc31v0qrnlkk-desktops/share/wayland-sessions/niri.desktop"
Loading theme configuration from "/run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Themes/japanese_aesthetic.conf"
Socket error:  "QLocalSocket::connectToServer: Invalid name"
Loading file:///run/current-system/sw/share/sddm/themes/sddm-astronaut-theme//Main.qml...
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
qt.multimedia.ffmpeg: Using Qt multimedia with FFmpeg version 7.1.1 GPL version 3 or later
qt.multimedia.ffmpeg: Available HW decoding frameworks:
qt.multimedia.ffmpeg:      vaapi
qt.multimedia.ffmpeg:      vulkan
qt.multimedia.ffmpeg: Available HW encoding frameworks:
qt.multimedia.ffmpeg:      vaapi
qt.multimedia.ffmpeg:      vulkan
Adding view for "eDP-1" QRect(0,0 1920x1080)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.2, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

@DaniD3v @uxodb 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399214
