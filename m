From: "Fractal-Tess" <Fractal-Tess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: code-cursor: Fails to launch due to egl dri2 error
Date: Wed, 19 Mar 2025 11:52:01 +0000
Message-ID: <391260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391260
X-GitHub-Login: Fractal-Tess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Starting `code-cursor` with the command `cursor .` shows a couple of warning and an error, failing to start a window and exiting.

The error message reads: 
`libEGL warning: egl: failed to create dri2 screen`

Running cursor with `--ozone-platform=x11` flag is able to start up the application properly.


### Steps to reproduce

Install cursor on the unstable branch via flakes

This is the lock of my flake's nixpkgs 
```json
"lastModified": 1742069588,
"narHash": "sha256-C7jVfohcGzdZRF6DO+ybyG/sqpo1h6bZi9T56sxLy+k=",
"owner": "NixOS",
"repo": "nixpkgs",
"rev": "c80f6a7e10b39afcc1894e02ef785b1ad0b0d7e5",
"type": "github"
```

### Expected behaviour

Cursor launches normaly

### Screenshots

_No response_

### Relevant log output

```console
❯ cursor .
@todesktop/runtime: skipping autoUpdater initialization because application is not in AppImage.
Warning: 'ozone-platform-hint' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-features' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'enable-wayland-ime' is not in the list of known options, but still passed to Electron/Chromium.
Warning: 'update' is not in the list of known options, but still passed to Electron/Chromium.
libEGL warning: egl: failed to create dri2 screen
```

### Additional context

I'm doing this kind of reporting for the first time, so I'm unsure if I missed some information. Let me know and I'll do my best to provide it

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/391260
