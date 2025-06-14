From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: windsurf: support Windsurf Browser
Date: Sat, 14 Jun 2025 14:09:50 +0000
Message-ID: <416700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416700
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

Windsurf Wave 10 introduced [Windsurf Browser](https://windsurf.com/blog/windsurf-wave-10-browser) but it cannot be launched from the Nix package.

It is based on Playwright and downloads the Chrome binary dynamically. It also requires additional dependencies.

I've successfully launched the browser using an FHS environment, including the following packages:
```sh
nix-build -I nixpkgs=. --keep-failed --keep-going --show-trace -o windsurf -E 'with (import <nixpkgs>{}); windsurf.fhsWithPackages (pkgs: with pkgs; [ glib nss pango nspr dbus atk cups expat libxkbcommon alsa-lib xorg.libX11 xorg.libXcomposite xorg.libXdamage xorg.libXext xorg.libXfixes xorg.libXrandr xorg.libxcb systemd libgbm cairo ])'
./windsurf/bin/windsurf
```
I am not sure if there is a better approach that does not require a FHS environment.

Additional information:

- The Chrome is installed under `~/.codeium/windsurf/ws-browser`.
- We can download error messages of the launcher with `Download Windsurf Diagnostics` command.

### Steps to reproduce

1. Launch `windsurf` from `master` branch.
2. Run `Open Windsurf Browser` command.

### Expected behaviour

A browser window opens.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.80, NixOS, 24.11 (Vicuna), 24.11.715057.5ef6c4259808`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@sarahec @xiaoxiangmoe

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416700
