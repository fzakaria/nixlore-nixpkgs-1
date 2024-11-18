From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `flutterPackages-source.stable`
Date: Mon, 18 Nov 2024 21:51:02 +0000
Message-ID: <357088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357088
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build `flutterPackages-source.stable`

## Build log
```
error: hash mismatch in fixed-output derivation '/nix/store/8gm5ff3jr086m4p97ai9vmax9b4bbnqg-flutter-engine-source-db49896cf25ceabc44096d5f088d86414e05a7aa-x86_64-linux-x86_64-linux.drv':
         specified: sha256-/jkMlcE0AZFWgTtUaUk8e/RxD31mObG91C6nfLzXdYU=
            got:    sha256-aQK3uD8n/V1ZH5+RbCNVZ1Fxx0Z33y5IEG4B0MVKh58=
```
## Additional context

This seems to just be a hash mismatch. The actual builds aren't really broken.

On my system, the whole build (not just the exact FOD that fails) can be fixed using this patch:
```diff
diff --git a/pkgs/development/compilers/flutter/versions/3_24/data.json b/pkgs/development/compilers/flutter/versions/3_24/data.json
index 114e3e88686e..c9e3d4b7744b 100644
--- a/pkgs/development/compilers/flutter/versions/3_24/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_24/data.json
@@ -11,7 +11,7 @@
     },
     "x86_64-linux": {
       "aarch64-linux": "sha256-/jkMlcE0AZFWgTtUaUk8e/RxD31mObG91C6nfLzXdYU=",
-      "x86_64-linux": "sha256-/jkMlcE0AZFWgTtUaUk8e/RxD31mObG91C6nfLzXdYU="
+      "x86_64-linux": "sha256-aQK3uD8n/V1ZH5+RbCNVZ1Fxx0Z33y5IEG4B0MVKh58="
     }
   },
   "dartVersion": "3.5.4",
```
I don't know if it's broken on other targets too. Other versions might also be affected. I don't have the energy to debug Flutter Engine builds on several platforms, so i'm just making an issue instead of submitting any PR.

What is the root cause? i have no idea lol

Additionally, it seems to be intended that `flutterPackages-source` is just an alternative way of building flutter, more "cleanly" than `flutterPackages-bin`, but i'd like to note that i wish to use `libflutter_engine.so` which is only available in the former, so my use case won't allow me to just use the `-bin` variant

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241109.76612b1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - channels(sodiboo): `""`
 - nixpkgs: `/nix/store/0sxsfzswhjck7f4sbsvznz285s4i7y64-source`

## Notify maintainers

@RossComputerGuy ([only](https://github.com/NixOS/nixpkgs/blob/3c28956cd3dbc885f973bde12a4fdace775af857/pkgs/development/compilers/flutter/engine/package.nix#L324)?)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357088
