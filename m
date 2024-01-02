From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: 119.0 -> unstable-2024-01-02
Date: Tue, 02 Jan 2024 21:49:10 +0000
Message-ID: <278359.patch.2b0f63962f56@nixpkgs.nixlore.dev>
In-Reply-To: <278359@nixpkgs.nixlore.dev>
References: <278359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278359/commits/2b0f63962f56bb69a07fa46cdc98297f58c93201
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of a year ago, this project switched to another repository.

I turned on all the features that were listed in [Cargo.toml](https://chromium.googlesource.com/crosvm/crosvm/+/refs/heads/main/Cargo.toml) as working on both aarch64 and x86_64.

This is perhaps too much. No package at the current moment depends on `crosvm`, so maybe it's OK.

I also deleted the updater, as the project no longer appears to have releases, and just deploys out of main. The most recent commit seemed as good as any.
---
 .../virtualization/crosvm/default.nix         | 43 +++++++--------
 .../virtualization/crosvm/update.py           | 54 -------------------
 2 files changed, 22 insertions(+), 75 deletions(-)
 delete mode 100755 pkgs/applications/virtualization/crosvm/update.py

diff --git a/pkgs/applications/virtualization/crosvm/default.nix b/pkgs/applications/virtualization/crosvm/default.nix
index a0f1f6eca652..6406237bc13f 100644
--- a/pkgs/applications/virtualization/crosvm/default.nix
+++ b/pkgs/applications/virtualization/crosvm/default.nix
@@ -1,50 +1,51 @@
 { lib, rustPlatform, fetchgit, fetchpatch
-, pkg-config, protobuf, python3, wayland-scanner
+, pkg-config, protobuf, python3, wayland-scanner, dbus, libva, libX11, libXext, mesa, ffmpeg
 , libcap, libdrm, libepoxy, minijail, virglrenderer, wayland, wayland-protocols
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "crosvm";
-  version = "119.0";
+  version = "unstable-2024-01-02";
 
   src = fetchgit {
-    url = "https://chromium.googlesource.com/chromiumos/platform/crosvm";
-    rev = "b9977397be2ffc8154bf55983eb21495016d48b5";
-    sha256 = "oaCWiyYWQQGERaUPSekUHsO8vaHzIA5ZdSebm/qRR7I=";
+    url = "https://chromium.googlesource.com/crosvm/crosvm";
+    rev = "dbdd15966d6bb8239f33d31a658221cac47e3666";
+    sha256 = "sha256-UyGzimfksHdMMI3bzmctLqQqWRo5WVj04t+ElcX32Tg=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch {
-      name = "test-page-size-fix.patch";
-      url = "https://chromium.googlesource.com/crosvm/crosvm/+/d9bc6e99ff5ac31d7d88b684c938af01a0872fc1%5E%21/?format=TEXT";
-      decode = "base64 -d";
-      includes = [ "src/crosvm/config.rs" ];
-      hash = "sha256-3gfNzp0WhtNr+8CWSISCJau208EMIo3RJhM+4SyeV3o=";
-    })
-  ];
-
   separateDebugInfo = true;
 
-  cargoHash = "sha256-U/sF/0OWxA41iZsOTao8eeb98lluqOwcPwwA4emcSFc=";
+  cargoHash = "sha256-hTJFrqFzoARugKvXuCxLhuXDJEkWzNe8uAl2EtISE4k=";
 
   nativeBuildInputs = [
     pkg-config protobuf python3 rustPlatform.bindgenHook wayland-scanner
   ];
 
   buildInputs = [
-    libcap libdrm libepoxy minijail virglrenderer wayland wayland-protocols
+    dbus
+    ffmpeg
+    libcap
+    libdrm
+    libepoxy
+    libva
+    libX11
+    libXext
+    mesa
+    minijail
+    virglrenderer
+    wayland
+    wayland-protocols
   ];
 
   preConfigure = ''
     patchShebangs third_party/minijail/tools/*.py
   '';
 
-  CROSVM_USE_SYSTEM_VIRGLRENDERER = true;
-
-  buildFeatures = [ "default" "virgl_renderer" "virgl_renderer_next" ];
+  env.CROSVM_USE_SYSTEM_VIRGLRENDERER = "1";
+  env.CROSVM_USE_SYSTEM_MINIGBM = "1";
 
-  passthru.updateScript = ./update.py;
+  buildFeatures = [ "all-default" ];
 
   meta = with lib; {
     description = "A secure virtual machine monitor for KVM";
diff --git a/pkgs/applications/virtualization/crosvm/update.py b/pkgs/applications/virtualization/crosvm/update.py
deleted file mode 100755
index 62e195d3426f..000000000000
--- a/pkgs/applications/virtualization/crosvm/update.py
+++ /dev/null
@@ -1,54 +0,0 @@
-#! /usr/bin/env nix-shell
-#! nix-shell -p common-updater-scripts python3
-#! nix-shell -i python
-
-import csv
-import json
-import re
-import shlex
-import subprocess
-from os.path import abspath, dirname, splitext
-from urllib.request import urlopen
-
-# CrOS version numbers look like this:
-# [<chrome-major-version>.]<tip-build>.<branch-build>.<branch-branch-build>
-#
-# As far as I can tell, branches are where internal Google
-# modifications are added to turn Chromium OS into Chrome OS, and
-# branch branches are used for fixes for specific devices.  So for
-# Chromium OS they will always be 0.  This is a best guess, and is not
-# documented.
-with urlopen('https://chromiumdash.appspot.com/cros/download_serving_builds_csv?deviceCategory=ChromeOS') as resp:
-    reader = csv.reader(map(bytes.decode, resp))
-    header = reader.__next__()
-    cr_stable_index = header.index('cr_stable')
-    cros_stable_index = header.index('cros_stable')
-    chrome_version = []
-    platform_version = []
-
-    for line in reader:
-        if line[cr_stable_index] == "no update":
-            continue
-        this_chrome_version = list(map(int, line[cr_stable_index].split('.')))
-        this_platform_version = list(map(int, line[cros_stable_index].split('.')))
-        chrome_version = max(chrome_version, this_chrome_version)
-        platform_version = max(platform_version, this_platform_version)
-
-chrome_major_version = chrome_version[0]
-chromeos_tip_build = platform_version[0]
-release_branch = f'release-R{chrome_major_version}-{chromeos_tip_build}.B'
-
-# Determine the git revision.
-with urlopen(f'https://chromium.googlesource.com/chromiumos/platform/crosvm/+/refs/heads/{release_branch}?format=JSON') as resp:
-    resp.readline() # Remove )]}' header
-    rev = json.load(resp)['commit']
-
-# Determine the patch version by counting the commits that have been
-# added to the release branch since it forked off the chromeos branch.
-with urlopen(f'https://chromium.googlesource.com/chromiumos/platform/crosvm/+log/refs/heads/chromeos..{rev}?format=JSON') as resp:
-    resp.readline() # Remove )]}' header
-    branch_commits = json.load(resp)['log']
-    version = f'{chrome_major_version}.{len(branch_commits)}'
-
-# Update the version, git revision, and hash in crosvm's default.nix.
-subprocess.run(['update-source-version', 'crosvm', f'--rev={rev}', version])
