From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/65] chore: Remove `with lib` from various freebsd packages
Date: Mon, 17 Jun 2024 08:10:00 +0000
Message-ID: <320475.patch.e589fdb72dc1@nixpkgs.nixlore.dev>
In-Reply-To: <320475@nixpkgs.nixlore.dev>
References: <320475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320475/commits/e589fdb72dc10efa9439d6a69ca2711508fb6063
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix | 8 ++++----
 pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix  | 4 ++--
 pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix            | 6 +++---
 pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix           | 8 ++++----
 pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix               | 6 +++---
 5 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
index 7e4c13c77b56..002b9276cf5b 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod-firmware.nix
@@ -42,13 +42,13 @@ mkDerivation rec {
 
   KMODDIR = "${builtins.placeholder "out"}/kernel";
 
-  meta = with lib; {
+  meta = {
     description = "GPU firmware for FreeBSD drm-kmod";
     platforms = lib.platforms.freebsd;
     license =
-      lib.optional withAmd licenses.unfreeRedistributableFirmware
+      lib.optional withAmd lib.licenses.unfreeRedistributableFirmware
       # Intel license prohibits modification. this will wrap firmware files in an ELF
-      ++ lib.optional withIntel licenses.unfree;
-    sourceProvenance = [ sourceTypes.binaryFirmware ];
+      ++ lib.optional withIntel lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
index 69d91f7fa048..42806392d217 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/drm-kmod/package.nix
@@ -42,10 +42,10 @@ mkDerivation {
 
   KMODDIR = "${builtins.placeholder "out"}/kernel";
 
-  meta = with lib; {
+  meta = {
     description = "Linux drm driver, ported to FreeBSD";
     platforms = lib.platforms.freebsd;
-    license = with licenses; [
+    license = with lib.licenses; [
       bsd2
       gpl2Only
     ];
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix
index 2ddaa0412fbb..fcb4b29dc14d 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/libzfs.nix
@@ -78,8 +78,8 @@ mkDerivation {
     "debug"
   ];
 
-  meta = with lib; {
-    platforms = platforms.freebsd;
-    license = with licenses; [ cddl ];
+  meta = {
+    platforms = lib.platforms.freebsd;
+    license = with lib.licenses; [ cddl ];
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix b/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix
index 7a315a13d4ea..33b7acdf9800 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/syslogd.nix
@@ -14,10 +14,10 @@ mkDerivation {
 
   MK_TESTS = "no";
 
-  meta = with lib; {
+  meta = {
     description = "FreeBSD syslog daemon";
-    maintainers = with maintainers; [ artemist ];
-    platforms = platforms.freebsd;
-    license = licenses.bsd2;
+    maintainers = with lib.maintainers; [ artemist ];
+    platforms = lib.platforms.freebsd;
+    license = lib.licenses.bsd2;
   };
 }
diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix
index 1037ceb0130d..505fa37fe2d7 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/zfs.nix
@@ -39,9 +39,9 @@ mkDerivation {
     "debug"
   ];
 
-  meta = with lib; {
-    platforms = platforms.freebsd;
-    license = with licenses; [
+  meta = {
+    platforms = lib.platforms.freebsd;
+    license = with lib.licenses; [
       cddl
       bsd2
     ];
