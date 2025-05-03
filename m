From: "CuboidRaptor" <CuboidRaptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox Dev Edition: Fails to set WM_CLASS correctly
Date: Sat, 03 May 2025 22:49:13 +0000
Message-ID: <404018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404018
X-GitHub-Login: CuboidRaptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When launching firefox, either from commandline or with the desktop, it doesn't set the wm class correctly. This causes it to not get associated with the .desktop file, i.e. it doesn't get grouped with other windows in the DE panel.

### Steps to reproduce

Install `firefox-devedition` or `firefox-devedition-bin`
Pin the app to panel with your desktop
Launch the app (it doesn't get grouped)

`xprop WM_CLASS` shows that the running window has WM_CLASS `firefox-dev`, though the .desktop file has `firefox-devedition`/`firefox-aurora`

### Expected behaviour

The app should launch with the correct WM_CLASS.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Looking at the source code, setting the WM_CLASS is done with `--name`, which doesn't work on my system (and might be wayland-specific? I'm not sure)

I think the solution for this bug is to just add `--class ${wmClass}` to the `makeDesktopItem` `exec` field on line 210.
Probably something like `exec = "${launcherName} --name ${wmClass} --class ${wmClass} %U";`
(in both `firefox-devedition` and `firefox-devedition-bin`. This bug might also happen in normal `firefox`? I'm not sure.)

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250503.7a2622e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/n5xdr9b74ni7iiqgbcv636a6d4ywfhbn-source`

### Notify maintainers

@jopejoe1 @rhendric @taku0 @lovesegfault 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/404018
