From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udevCheckHook: guard platform
Date: Wed, 21 May 2025 17:37:05 +0000
Message-ID: <409488.patch.abeca9a5e38b@nixpkgs.nixlore.dev>
In-Reply-To: <409488@nixpkgs.nixlore.dev>
References: <409488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409488/commits/abeca9a5e38bacfe6f752140827800a57a9e9344
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is technically possible to guard all udevCheckHook usages behind
`lib.optionals (lib.meta.availableOn stdenv.buildPlatform systemdMinimal)`.

However, doing this is hard to read, clunky, and hard to discover.
*Not* doing such a guard would mean cross-compilation darwin -> linux breaks.
The workaround here is to just accept any udev rules if they can't be properly checked.

(cherry picked from commit 1461a8401c9a489429b770e4a2fe455af50a53e4)
---
 pkgs/by-name/ud/udevCheckHook/hook.sh     |  2 +-
 pkgs/by-name/ud/udevCheckHook/package.nix | 12 ++++++++++--
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ud/udevCheckHook/hook.sh b/pkgs/by-name/ud/udevCheckHook/hook.sh
index 507e0292b8c8..bdb8e9c1f746 100644
--- a/pkgs/by-name/ud/udevCheckHook/hook.sh
+++ b/pkgs/by-name/ud/udevCheckHook/hook.sh
@@ -21,7 +21,7 @@ udevCheckHook() {
     echo Finished udevCheckPhase
 }
 
-if [[ -z "${dontUdevCheck-}" ]]; then
+if [[ -z "${dontUdevCheck-}" && -n "@udevadm@" ]]; then
     echo "Using udevCheckHook"
     preInstallCheckHooks+=(udevCheckHook)
 fi
diff --git a/pkgs/by-name/ud/udevCheckHook/package.nix b/pkgs/by-name/ud/udevCheckHook/package.nix
index 61a82530cdd3..261a503595ea 100644
--- a/pkgs/by-name/ud/udevCheckHook/package.nix
+++ b/pkgs/by-name/ud/udevCheckHook/package.nix
@@ -2,12 +2,20 @@
   lib,
   makeSetupHook,
   systemdMinimal,
+  udev,
+  stdenv,
 }:
-
+let
+  # udev rules can only be checked if systemd (specifically, 'udevadm') can be executed on build platform
+  # if udev is not available on hostPlatform, there is no point in checking rules
+  applyHook =
+    lib.meta.availableOn stdenv.hostPlatform udev
+    && lib.meta.availableOn stdenv.buildPlatform systemdMinimal;
+in
 makeSetupHook {
   name = "udev-check-hook";
   substitutions = {
-    udevadm = lib.getExe' systemdMinimal "udevadm";
+    udevadm = if applyHook then lib.getExe' systemdMinimal "udevadm" else "";
   };
   meta = {
     description = "check validity of udev rules in outputs";
