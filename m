From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gdalinfo` "Cannot open TIFF file due to missing codec WEBP" error
Date: Wed, 06 Dec 2023 01:51:27 +0000
Message-ID: <272390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272390
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[The GDAL build inputs include libwebp](https://github.com/NixOS/nixpkgs/blob/91050ea1e57e50388fa87a3302ba12d188ef723a/pkgs/development/libraries/gdal/default.nix#L175), but this does not seem to be enough for `gdalinfo` to read WEBP-encoded files.

Related: [WEBP support build instructions for Ubuntu 22.04](https://github.com/linz/elevation/blob/13121ef45962529040cbc4fce6ecc8a2dea97fae/docs/tiff-compression/README.md#lerc-support-in-gdalqgis-on-ubuntu-linux-2204-long-term-support-lts)

### Steps to reproduce

```
❯ gdalinfo PATH_TO_WEBP_ENCODED.tiff
Warning 1: PATH_TO_WEBP_ENCODED.tiff: PATH_TO_WEBP_ENCODED.tiff:WEBP compression support is not configured
ERROR 1: PATH_TO_WEBP_ENCODED.tiff: Cannot open TIFF file due to missing codec WEBP.
gdalinfo failed - unable to open 'PATH_TO_WEBP_ENCODED.tiff'.
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1209.933d7dc15509`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272390
