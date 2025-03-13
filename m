From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] opentabletdriver: use nix-update-script
Date: Thu, 13 Mar 2025 03:19:23 +0000
Message-ID: <389421.patch.0592f9634aa7@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/0592f9634aa7a3f8e7f81bc08553e66b3ccc3416
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentabletdriver/package.nix | 3 ++-
 pkgs/by-name/op/opentabletdriver/update.sh   | 8 --------
 2 files changed, 2 insertions(+), 9 deletions(-)
 delete mode 100755 pkgs/by-name/op/opentabletdriver/update.sh

diff --git a/pkgs/by-name/op/opentabletdriver/package.nix b/pkgs/by-name/op/opentabletdriver/package.nix
index 9ddcef1c9c37..1e682d20123e 100644
--- a/pkgs/by-name/op/opentabletdriver/package.nix
+++ b/pkgs/by-name/op/opentabletdriver/package.nix
@@ -17,6 +17,7 @@
   udev,
   wrapGAppsHook3,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildDotnetModule (finalAttrs: {
@@ -122,7 +123,7 @@ buildDotnetModule (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/otd-daemon";
 
   passthru = {
-    updateScript = ./update.sh;
+    updateScript = nix-update-script { };
     tests = {
       otd-runs = nixosTests.opentabletdriver;
     };
diff --git a/pkgs/by-name/op/opentabletdriver/update.sh b/pkgs/by-name/op/opentabletdriver/update.sh
deleted file mode 100755
index 61eac4b8b5da..000000000000
--- a/pkgs/by-name/op/opentabletdriver/update.sh
+++ /dev/null
@@ -1,8 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p bash nix nix-update git cacert
-set -euo pipefail
-
-prev_version=$(nix eval --raw -f. opentabletdriver.version)
-nix-update opentabletdriver
-[[ $(nix eval --raw -f. opentabletdriver.version) == "$prev_version" ]] ||
-  "$(nix-build . -A opentabletdriver.fetch-deps --no-out-link)"
