From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] libideviceactivation: 1.1.1 -> 1.1.1-unstable-2024-05-29
Date: Fri, 18 Oct 2024 16:05:20 +0000
Message-ID: <349567.patch.4837770d437f@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/4837770d437fea0d961371c1020eb41a44f0025a
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libideviceactivation/package.nix       | 49 ++++++++++---------
 1 file changed, 27 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/li/libideviceactivation/package.nix b/pkgs/by-name/li/libideviceactivation/package.nix
index dffe780d28a8..955ed2c1576a 100644
--- a/pkgs/by-name/li/libideviceactivation/package.nix
+++ b/pkgs/by-name/li/libideviceactivation/package.nix
@@ -1,55 +1,60 @@
 {
+  lib,
   stdenv,
   fetchFromGitHub,
-  lib,
-  pkg-config,
+  unstableGitUpdater,
+
   automake,
   autoreconfHook,
-  libtool,
-  libplist,
+  pkg-config,
+
+  curl,
   libimobiledevice,
+  libplist,
+  libtool,
   libxml2,
-  curl,
   usbmuxd,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "libideviceactivation";
-  version = "1.1.1";
+  version = "1.1.1-unstable-2024-05-29";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
     repo = "libideviceactivation";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-owcQpCN4+A785oy9pCboJIyfpgZ6X+8PRzqGtWpYl2w=";
+    rev = "ecc10ef8048c6591b936c5ca1b0971157087e6b2";
+    hash = "sha256-iD6TJGwKjR6otzN0KL4BX+6DeEX5Z0oJcZlfzHr1lMc=";
   };
 
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
-    pkg-config
     automake
     autoreconfHook
+    pkg-config
   ];
 
   buildInputs = [
-    libtool
-    libplist
+    curl
     libimobiledevice
+    libplist
+    libtool
     libxml2
-    curl
     usbmuxd
   ];
 
-  installFlags = [ "PREFIX=$(out)" ];
-
-  meta = {
+  meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libideviceactivation";
     description = "Library to manage the activation process of Apple iOS devices";
-    homepage = "https://libimobiledevice.org";
-    license = with lib.licenses; [
-      lgpl21
-      gpl3
+    license = with licenses; [
+      gpl3Only
+      lgpl21Only
+    ];
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      clebs
+      frontear
     ];
     mainProgram = "ideviceactivation";
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ clebs ];
   };
 })
