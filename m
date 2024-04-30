From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 30 Apr 2024 15:35:50 +0000
Message-ID: <307833.c2085697749@nixpkgs.nixlore.dev>
In-Reply-To: <307833@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#issuecomment-2085697749
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 307833` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- super-slicer: plain log <https://termbin.com/2the>

  1 package failed to build and are new build failure:

- super-slicer.debug: plain log <https://termbin.com/eb2d>

19 packages built:

- bambu-studio
- bambu-studio.debug
- blender
- blender-hip
- materialx
- openimagedenoise
- openusd
- openvdb
- openvdb.dev
- orca-slicer
- orca-slicer.debug
- prusa-slicer
- prusa-slicer.debug
- python311Packages.openusd
- sse2neon
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer-latest
- super-slicer-latest.debug

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bambu-studio.debug:

got build log for '/nix/store/r9dadl15hpk57dabwn7qj0sc1bzgxi12-bambu-studio-01.09.00.70-debug' from 'daemon'
When evaluating attribute ‘bambu-studio.debug’:
warning: unused-argument
Unused argument: `qhull`.
Near pkgs/applications/misc/bambu-studio/default.nix:40:3:
```
   |
40 |   qhull,
   |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/misc/bambu-studio/default.nix:46:3:
```
   |
46 |   fetchpatch,
   |   ^
```
bambu-studio:

got build log for '/nix/store/b884lc5clrmjb9rpzkjks3dqharrjrjf-bambu-studio-01.09.00.70' from 'daemon'
When evaluating attribute ‘bambu-studio’:
warning: environment-variables-go-to-env
Environment variable `NIX_CFLAGS_COMPILE` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/applications/misc/bambu-studio/default.nix:140:3:
```
    |
140 |   NIX_CFLAGS_COMPILE = "-Wno-ignored-attributes";
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md
warning: environment-variables-go-to-env
Environment variable `NIX_LDFLAGS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/applications/misc/bambu-studio/default.nix:143:3:
```
    |
143 |   NIX_LDFLAGS = lib.optionalString withSystemd "-ludev";
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md
warning: unused-argument
Unused argument: `qhull`.
Near pkgs/applications/misc/bambu-studio/default.nix:40:3:
```
   |
40 |   qhull,
   |   ^
```
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/applications/misc/bambu-studio/default.nix:46:3:
```
   |
46 |   fetchpatch,
   |   ^
```
blender-hip:

got build log for '/nix/store/r6g53af4f9yq0zsdbgywpajdd3d8ai39-blender-4.1.1' from 'daemon'
When evaluating attribute ‘blender-hip’:
warning: unused-argument
Unused argument: `darwin`.
Near pkgs/applications/misc/blender/default.nix:7:3:
```
  |
7 |   darwin,
  |   ^
```
blender:

got build log for '/nix/store/0caa3m6c18xi2m2iz6m9l0z0449z0hns-blender-4.1.1' from 'daemon'
When evaluating attribute ‘blender’:
warning: unused-argument
Unused argument: `darwin`.
Near pkgs/applications/misc/blender/default.nix:7:3:
```
  |
7 |   darwin,
  |   ^
```
prusa-slicer:

got build log for '/nix/store/2n41jq5ssm44rwz7275bxvcvr2xp9wy8-prusa-slicer-2.7.4' from 'daemon'
When evaluating attribute ‘prusa-slicer’:
warning: environment-variables-go-to-env
Environment variable `NIX_LDFLAGS` should be moved to `env` attribute rather than being passed directly to ‘stdenv.mkDerivation’.

Near pkgs/applications/misc/prusa-slicer/default.nix:128:3:
```
    |
128 |   NIX_LDFLAGS = lib.optionalString withSystemd "-ludev";
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/environment-variables-go-to-env.md

super-slicer-latest.debug:

got build log for '/nix/store/mny6a72bcynpsdx2hgpy6rjab2zjfs37-super-slicer-2.4.58.5-debug' from 'daemon'
When evaluating attribute ‘super-slicer-latest.debug’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern list\(APPEND\ wxWidgets_LIBRARIES\ libexpat\) doesn't match anything in file 'src/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern libexpat doesn't match anything in file 'src/libslic3r/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

super-slicer-latest:

got build log for '/nix/store/ddi8z5gfvqs1kjsg3d49i2fjbv07cxzv-super-slicer-2.4.58.5' from 'daemon'
When evaluating attribute ‘super-slicer-latest’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern list\(APPEND\ wxWidgets_LIBRARIES\ libexpat\) doesn't match anything in file 'src/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern libexpat doesn't match anything in file 'src/libslic3r/CMakeLists.txt'
Near pkgs/applications/misc/prusa-slicer/super-slicer.nix:83:
```
   |
83 |       inherit description;
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
