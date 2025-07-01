From: "AdrienLemaire" <AdrienLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: ghost cursor artifact
Date: Tue, 01 Jul 2025 12:58:24 +0000
Message-ID: <421491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421491
X-GitHub-Login: AdrienLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I hope this is not the wrong place, I first tried to go on [obs-studio's github](https://github.com/obsproject/obs-studio/issues), but I'm unable to create an issue there, being redirected to their website.

Obs studio (v31.0.3) works quite well for me using XPS 13 + hydenix (wayland/hyprland).
The only issue is about this ghost cursor artifact following my mouse, as if Obs studio was redrawing the cursor from rounded positions.

![Image](https://github.com/user-attachments/assets/7f499d47-4ba4-4988-9ce4-55f25608d194)

I'm using the `Screen Capture (PipeWire)` source, and I also noticed that enabling or disabling the `Show Cursor` option doesn't change anything (always seeing cursor with artifact).

![Image](https://github.com/user-attachments/assets/75f82e02-e1b3-440f-b132-001cf2772f41)

I couldn't find related issues in nixpkgs, has someone experienced this as well 
Looked into the cef-binary dependency, but couldn't find a related issue there as well.

### Steps to reproduce

- setup hydenix
- install obs-studio in `environment.systemPackages`
- execute obs-studio
- add source `Screen Capture (PipeWire)`
- start recording
- observe cursor with ghost artifact

### Expected behaviour

Recording the screen should only show one cursor

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250617.c539ae8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v4ks72fjgkk092wb0n41prh91jgamg9n-source`
```

### Notify maintainers

@jb55, @materusPL, @fpletz 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421491
