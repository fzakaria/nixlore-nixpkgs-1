From: "mdonoughe" <mdonoughe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libheif: thumbnailer blocked by sandboxing when using home-manager
Date: Wed, 29 Jan 2025 01:07:33 +0000
Message-ID: <377661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377661
X-GitHub-Login: mdonoughe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

`libheif.out` contains a `heif.thumbnailer` file that locates `heif-thumbnailer` by using the `PATH` variable. When using home-manager, you get something like this:

1. Nautilus finds `~/.nix-profile/share/thumbnailers/heif.thumbnailer` because `~/.nix-profile/share` is part of `$XDG_DATA_DIRS`.
2. `heif.thumbnailer` says to execute `heif-thumbnailer -s %s %i %o` to generate a thumbnail.
3. `bwrap` is invoked to generate the thumbnail safely.
4. `bwrap` cannot find `heif-thumbnailer` at `~/.nix-profile/bin/heif-thumbnailer`, despite it being in `PATH`, because `~/.nix-profile/bin` is not one of the paths bind mounted into the container.

I'm not sure what the correct solution is. It seems like `bwrap` should be getting invoked with `--ro-bind ~/.nix-profile/bin ~/.nix-profile/bin`, but the paths are being [patched directly into the binary at build time by the gnome-desktop package](https://github.com/NixOS/nixpkgs/blob/4e96537f163fad24ed9eb317798a79afc85b51b7/pkgs/by-name/gn/gnome-desktop/bubblewrap-paths.patch), so home-manager can't add a path.

Some other thumbnailer packages [put the absolute path to the executable into the thumbnailer file](https://github.com/NixOS/nixpkgs/commit/a38770bd69115aff3afde572bbce804df62fdaee), but AFAIK that's not possible with the libheif package because the thumbnailer file is in `libheif.out` and the executable is in `libheif.bin`, which already references `libheif.out` so going the other direction creates a cycle.

### Steps to reproduce

1. Install `libheif` and `libheif.out` using home-manager on a system that doesn't have `libheif` installed globally.
2. Open a folder containing heif files in Nautilus.

### Expected behaviour

The heif files should have thumbnails

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Failures will get cached in `~/.cache/thumbnails/fail`, so this directory needs to get cleared out between tests with the same images.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713549.035f8c0853c2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager-24.11.tar.gz, nixos-24.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### Notify maintainers

@gebner 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/377661
