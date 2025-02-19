From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsForQt5.xdg-desktop-portal-kde: File picker doesn't have video thumbnails despite video thumbnailer dependencies being installed
Date: Wed, 19 Feb 2025 21:41:43 +0000
Message-ID: <383485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383485
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Despite having the following defined
```nix
{pkgs, ...}: {
  xdg.portal = {
    xdgOpenUsePortal = true;
    enable = true;
    configPackages = [pkgs.xdg-desktop-portal-gtk pkgs.xdg-desktop-portal-kde pkgs.xdg-desktop-portal-hyprland];
    config = {
      common = {
        default = [
          "hyprland;gtk"
        ];
        "org.freedesktop.impl.portal.FileChooser" = [
          "kde"
        ];
      };
    };
  };

  systemd.user.extraConfig = ''
    DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin"
  '';
}
```
And
```nix
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    ffmpegthumbnailer
    libsForQt5.ffmpegthumbs
    libsForQt5.kio-extras # Not sure if this is really needed
  ];
}
```
I do not have video thumbnails in my file picker, on any other distro this would be enough to get them working. This leads me to suspect this is a NixOS issue with it not being able to find the correct libraries to enable video thumbnails

### Steps to reproduce

1. Setup file picker to use KDE one
2. Install the correct libraries for video thumbnails
3. Open Dolphin or 

### Expected behaviour

Video thumbnails appear when the correct dependencies are installed

### Screenshots

`libsForQt5.xdg-desktop-portal-kde`:
![Image](https://github.com/user-attachments/assets/9f0e25f5-d6c8-44c4-9bc6-1a8bba063d7d)
For comparison here is `lxqt.pcmanfm-qt`

![Image](https://github.com/user-attachments/assets/60d8b180-6bbd-4f92-9646-2ffe37617dc4)

### Relevant log output

```console

```

### Additional context

I have tested this to work on Arch and possibly Kubuntu once, also I have started Hyprland with `uwsm start -S hyprland-uwsm.desktop`

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.2, NixOS, 25.05 (Warbler), 25.05.20250216.d74a233`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s1fbk6a410xn8vcaj54iqv22agyn0ria-source`
```

### Notify maintainers


---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

@ttuegel @nyanloutre

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/383485
