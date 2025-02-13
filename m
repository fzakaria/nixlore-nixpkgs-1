From: "SandWoodJones" <SandWoodJones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprpolkitagent: authentication dialog does not open
Date: Thu, 13 Feb 2025 14:59:41 +0000
Message-ID: <381785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381785
X-GitHub-Login: SandWoodJones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I've enabled the hyprpolkitagent service. When running `pkexec ls /` I get no authentication dialog and the program seems to hang until I terminate it.

### Steps to reproduce

1) Install `hyprpolkitagent`
2) `systemctl --user enable --now hyprpolkitagent.service` (https://wiki.hyprland.org/Hypr-Ecosystem/hyprpolkitagent/#usage)
3) `pkexec ls /`
4) nothing should happen, no authentication dialog

### Expected behaviour

The hyprpolkitagent authentication window should open, request my password and run `ls` with elevated privileges

### Screenshots

_No response_

### Relevant log output

```console
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: Listener adapter polkit_qt_listener_initiate_authentication
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: GSimpleAsyncResult: 0x27af0780
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: polkit_qt_listener_initiate_authentication callback for  0x27a5eea0
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: ERROR: QQuickStyle::setStyle() must be called before loading QML that imports Qt Quick Controls 2.
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: QQmlApplicationEngine failed to load component
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: qrc:/qt/qml/hpa/qml/main.qml: module "org.hyprland.style" is not installed
fev 13 11:37:48 loamy-sand hyprpolkitagent[1778]: REQUEST
fev 13 11:38:00 loamy-sand hyprpolkitagent[1778]: cancelled_cb for  0x27a5eea0
fev 13 11:38:00 loamy-sand hyprpolkitagent[1778]: Listener adapter polkit_qt_listener_initiate_authentication_finish
fev 13 11:38:00 loamy-sand polkitd[1067]: Operator of unix-session:2 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:1921:4079 [-zsh] (owned by unix-user:swj)
fev 13 11:38:00 loamy-sand hyprpolkitagent[1778]: polkit_qt_listener_initiate_authentication_finish callback for  0x27a5eea0
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.10-zen1, NixOS, 25.05 (Warbler), 25.05.20250126.852ff1d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.4`
 - nixpkgs: `/nix/store/wshnc0kqk1qz7iffb1yqri8a5cy6v7w5-source`

### Notify maintainers

@donovanglover 
@fufexan 
@JohnRTitor 
@khaneliman 
@NotAShelf 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381785
