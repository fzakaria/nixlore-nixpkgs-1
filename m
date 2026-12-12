From: "fuma-afk" <fuma-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nchat: add libpng for pasting images from clipboard
Date: Sat, 12 Dec 2026 13:30:01 +0000
Message-ID: <601348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601348
X-GitHub-Login: fuma-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

nchat's README states that pasting images directly from the clipboard
requires libpng (libpng-dev on Debian-based distros). Currently the
package does not list `libpng` in `buildInputs`, so the built binary is
not linked against it and image paste from the clipboard does not work.

This adds `libpng` to `buildInputs`.

Note: on Wayland, `wl-clipboard` is also needed at runtime for clipboard
functionality; I left that out of this PR to keep the change minimal.
This touches the same file as #521344 (Signal support) but is independent
of it.

## Verification

Before (nchat from nixpkgs-unstable):

```
$ ldd $(nix build nixpkgs#nchat --no-link --print-out-paths)/bin/nchat | grep -i png
(no output)
```

After (same package with `libpng` added to `buildInputs`, built via an
`overrideAttrs` in my config, which is equivalent to this change):

```
$ ldd $(readlink -f $(which nchat)) | grep -i png
libpng16.so.16 => /nix/store/sf6mp9pmh10cf4kil8y4iy163wm178x3-libpng-apng-1.6.59/lib/libpng16.so.16 (0x00007a5faae71000)
```

Pasting an image from the clipboard (`wl-copy`, Wayland) with Alt-v works,
and nchat immediately asks whether to send the image.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested basic functionality of the binary
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601348
base-commit: aa927a1a636d8064ab0d0a955d376287ebaad315
