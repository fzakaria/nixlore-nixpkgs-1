From: "pneg" <pneg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/xdg: fails to lauch portals on niri wm
Date: Thu, 20 Mar 2025 07:05:03 +0000
Message-ID: <391489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391489
X-GitHub-Login: pneg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

xdg-desktop-portal-gtk fails whenever I log in with "cannot open display" or "Error reading events from display: Broken pipe." If I restart it manually it runs, but I have to restart xdg-desktop-portal-gnome too to get the filepicker, screensharing, etc. to function.


### Steps to reproduce

1. Add the following to configuration.nix:
```
{
  environment.systemPackages = with pkgs; [
    nautilus # needed for filepicker to function
  ];
  programs.niri.enable = true;
}
```
2. Launch niri and check the status of xdg-desktop-portal-gtk

### Expected behaviour

xdg-desktop-portal-gtk should launch successfully

### Screenshots

_No response_

### Relevant log output

```console
Mar 20 01:56:48 pc .xdg-desktop-po[37491]: Error reading events from display: Broken pipe
Mar 20 01:56:48 pc systemd[1641]: xdg-desktop-portal-gtk.service: Main process exited, code=exited, status=1/FAILURE
Mar 20 01:56:48 pc systemd[1641]: xdg-desktop-portal-gtk.service: Failed with result 'exit-code'.
Mar 20 01:56:48 pc systemd[1641]: xdg-desktop-portal-gtk.service: Consumed 4.076s CPU time, 10.6M memory peak, 7.5M memory swap pe>
Mar 20 01:56:55 pc systemd[1641]: Starting Portal service (GTK/GNOME implementation)...
Mar 20 01:56:55 pc .xdg-desktop-po[178587]: cannot open display: 
Mar 20 01:56:55 pc systemd[1641]: xdg-desktop-portal-gtk.service: Main process exited, code=exited, status=1/FAILURE
Mar 20 01:56:55 pc systemd[1641]: xdg-desktop-portal-gtk.service: Failed with result 'exit-code'.
Mar 20 01:56:55 pc systemd[1641]: Failed to start Portal service (GTK/GNOME implementation).
```

### Additional context

Similar issue: https://github.com/NixOS/nixpkgs/issues/386341

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11-valve10, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers

@jtojnar
@sodiboo
@getchoo
@foo-dogsquared
@iogamaster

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
GitHub: https://github.com/NixOS/nixpkgs/issues/391489
