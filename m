From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pilot-link: unbreak on GCC 14
Date: Sun, 27 Apr 2025 21:16:44 +0000
Message-ID: <402369.patch.169dcf7b7525@nixpkgs.nixlore.dev>
In-Reply-To: <402369@nixpkgs.nixlore.dev>
References: <402369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402369/commits/169dcf7b75253241a6929830f4f27b2ec71c2754
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pilot-link/incompatible-pointer-type.patch | 15 +++++++++++++++
 pkgs/by-name/pi/pilot-link/package.nix            |  9 +++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch

diff --git a/pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch b/pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch
new file mode 100644
index 000000000000..114f88cfa537
--- /dev/null
+++ b/pkgs/by-name/pi/pilot-link/incompatible-pointer-type.patch
@@ -0,0 +1,15 @@
+Index: pilot-link/src/pilot-read-todos.c
+===================================================================
+--- pilot-link/src/pilot-read-todos.c
++++ pilot-link/src/pilot-read-todos.c
+@@ -216,9 +216,9 @@
+ 				break;
+ 		}
+ 		else {
+ 			if (pi_file_read_record
+-			    (pif, i, (void *) &ptr, &len, &attr, &category,
++			    (pif, i, (void *) &ptr, (size_t *) &len, &attr, &category,
+ 			     0))
+ 				break;
+ 
+ 			pi_buffer_clear(recbuf);
diff --git a/pkgs/by-name/pi/pilot-link/package.nix b/pkgs/by-name/pi/pilot-link/package.nix
index e8eef25e3652..d79d200af788 100644
--- a/pkgs/by-name/pi/pilot-link/package.nix
+++ b/pkgs/by-name/pi/pilot-link/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation {
   pname = "pilot-link";
-  version = "0.12.3-unstable-2022-09-26";
+  version = "0.13.0-unstable-2022-09-26";
 
   src = fetchFromGitHub {
     owner = "desrod";
@@ -33,7 +33,10 @@ stdenv.mkDerivation {
   # https://github.com/desrod/pilot-link/issues/16
   # https://aur.archlinux.org/packages/pilot-link-git
   patches =
-    [ ./configure-checks.patch ]
+    [
+      ./configure-checks.patch
+      ./incompatible-pointer-type.patch
+    ]
     ++ lib.optionals enableConduits [ ./format-string-literals.patch ]
     ++ lib.optionals enableLibpng [ ./pilot-link-png14.patch ];
 
@@ -56,6 +59,8 @@ stdenv.mkDerivation {
     ++ lib.optionals enableLibpng [ "--enable-libpng" ]
     ++ lib.optionals enableLibusb [ "--enable-libusb" ];
 
+  enableParallelBuilding = true;
+
   meta = {
     description = "Suite of tools for connecting to PalmOS handheld devices";
     homepage = "https://github.com/desrod/pilot-link";
