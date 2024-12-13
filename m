From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libaom: missing `tune=butteraugli`
Date: Fri, 13 Dec 2024 20:23:50 +0000
Message-ID: <365011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365011
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
libaom is compiled without `CONFIG_TUNE_BUTTERAUGLI`, which means `tune=butteraugli` can't be used with aomenc. Please build libaom with this flag so it can be used.

It mandates that libaom be linked against libjxl.

### Steps to reproduce
1. `avifenc -s 0 -d 10 -a end-usage=q -a cq-level=13 -a tune=butteraugli pic.png pic.avif`

Relevant output from the above command:
```
ERROR: Failed to encode image: Invalid codec-specific option
Diagnostics:
 * aom_codec_set_option("tune", "butteraugli") failed: Invalid parameter: This error may be related to the wrong configuration options: try to set -DCONFIG_TUNE_BUTTERAUGLI=1 at the time CMake is run.
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 25.05 (Warbler), 25.05beta720697.5d67ea6b4b63`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365011
