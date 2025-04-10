From: "denisfalqueto" <denisfalqueto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grandorgue: add wrapGAppsHook to nativeBuildInputs to fix error when openning GTK dialogs
Date: Thu, 10 Apr 2025 13:44:22 +0000
Message-ID: <397674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/397674
X-GitHub-Login: denisfalqueto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

When opening a file dialog in GrandOrgue, the following message shows on terminal:

`GLib-GIO-ERROR **: No GSettings schemas are installed on the system`

The app will crash.

### Steps to reproduce

In KDE Plasma or another non GTK desktop environment, just open GrandOrgue and try to import organ package. The crash will happen.

### Expected behaviour

The native GTK dialog should show up.

### Screenshots

_No response_

### Relevant log output

```console
`GLib-GIO-ERROR **: No GSettings schemas are installed on the system`
```

### Additional context

According to https://github.com/NixOS/nixpkgs/issues/16285#issuecomment-496318009, this could be fixed bu adding wrapGAppsHook to nativeBuildInputs build attribute.

I have a local workaround that just forces the environment variable GSETTINGS_SCHEMA_DIR, but that's temporary and I believe that the preferred solution is using wrapGAppsHook.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-zen1, NixOS, 25.05 (Warbler), 25.05.20250409.6a39c6e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/5r0zii3rap2dyfyip31pdf9f0hpvv3d7-source`


### Notify maintainers

@puzzlewolf 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/397674
