From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] libirecovery: 1.2.0 -> 1.2.1-unstable-2024-10-10
Date: Fri, 18 Oct 2024 16:05:22 +0000
Message-ID: <349567.patch.9566b1530aec@nixpkgs.nixlore.dev>
In-Reply-To: <349567@nixpkgs.nixlore.dev>
References: <349567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349567/commits/9566b1530aec60f106d6884f9c9776d6c07591d0
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libirecovery/default.nix        | 52 +++++++++++--------
 1 file changed, 31 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/libirecovery/default.nix b/pkgs/development/libraries/libirecovery/default.nix
index c58287aedad1..f4ba51c652a2 100644
--- a/pkgs/development/libraries/libirecovery/default.nix
+++ b/pkgs/development/libraries/libirecovery/default.nix
@@ -1,39 +1,46 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, pkg-config
-, libusb1
-, readline
-, libimobiledevice-glue
-}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
 
-stdenv.mkDerivation rec {
-  pname = "libirecovery";
-  version = "1.2.1";
+  autoreconfHook,
+  pkg-config,
 
-  outputs = [ "out" "dev" ];
+  libimobiledevice-glue,
+  libusb1,
+  readline,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libirecovery";
+  version = "1.2.1-unstable-2024-10-10";
 
   src = fetchFromGitHub {
     owner = "libimobiledevice";
-    repo = pname;
-    rev = version;
+    repo = "libirecovery";
+    rev = "2fb767d784c01269a0ded5bacd5539aee3768c35";
     hash = "sha256-R+oBC7F4op0qoIk3d/WqS4MwzZY3WMAMIqlJfJb188Q=";
   };
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+  passthru.updateScript = unstableGitUpdater { };
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
   ];
 
   buildInputs = [
+    libimobiledevice-glue
     libusb1
     readline
-    libimobiledevice-glue
   ];
 
   preAutoreconf = ''
-    export RELEASE_VERSION=${version}
+    export RELEASE_VERSION=${finalAttrs.version}
   '';
 
   # Packager note: Not clear whether this needs a NixOS configuration,
@@ -45,16 +52,19 @@ stdenv.mkDerivation rec {
   ];
 
   meta = with lib; {
+    homepage = "https://github.com/libimobiledevice/libirecovery";
     description = "Library and utility to talk to iBoot/iBSS via USB on Mac OS X, Windows, and Linux";
     longDescription = ''
       libirecovery is a cross-platform library which implements communication to
       iBoot/iBSS found on Apple's iOS devices via USB. A command-line utility is also
       provided.
     '';
-    homepage = "https://github.com/libimobiledevice/libirecovery";
     license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ nh2 ];
-    mainProgram = "irecovery";
     platforms = platforms.unix;
+    maintainers = with maintainers; [
+      frontear
+      nh2
+    ];
+    mainProgram = "irecovery";
   };
-}
+})
