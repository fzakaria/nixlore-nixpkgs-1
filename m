From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?swaybg_fails_to_render_webp:_Couldn=E2=80=99t_recognize_the_ima?= =?utf-8?q?ge_file_format?=
Date: Sun, 23 Jun 2024 15:05:01 +0000
Message-ID: <321983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321983
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
as per https://github.com/swaywm/swaybg/issues/76, webp images seem rejected by `swaybg` under NixOS.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `swaybg` and `webp-pixbuf-loader`
1. swaybg -i img.webp
1. find error: `[background-image.c:30] Failed to load background image (Couldn’t recognize the image file format for file “img.webp”).`

### Expected behavior
any image formats supported by `swaybg` work

### Additional context

this may be about `gdk-pixbuf` detecting `webp-pixbuf-loader`, tho its package [does do stuff](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/webp-pixbuf-loader/default.nix) about this (and confirmed on my end, `libpixbufloader-webp.so` is present in `/run/current-system/sw/lib/gdk-pixbuf-2.0/2.10.0/loaders/` and `/etc/profiles/per-user/kiara/lib/gdk-pixbuf-2.0/2.10.0/loaders/`).

c.f. #221017 similarly mentions webp issues in `gdk-pixbuf`, tho using `librsvg`

### Notify maintainers

@primeos
@bobby285271
@hedning
@jtojnar
@dasj19
@cwyc

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.2-zen1, NixOS, 24.11 (Vicuña), 24.11.20240525.47e03a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.90.0-beta.1-lixpre20240506-b6799ab`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321983
