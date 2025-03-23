From: "Issam E. Maghni" <issam.e.maghni@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-jlink: add stdenv.cc.cc to build inputs
Date: Sun, 23 Mar 2025 21:00:02 +0000
Message-ID: <392510.patch.23ac43789c58@nixpkgs.nixlore.dev>
In-Reply-To: <392510@nixpkgs.nixlore.dev>
References: <392510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392510/commits/23ac43789c58d21daaa0de85bde1482bb77537ab
X-GitHub-Login: concatime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the cross-compilation build.

> $ nix-build -A pkgsCross.armv7l-hf-multiplatform.segger-jlink-headless
> ...
> auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by
> /nix/store/pzywjcirb8naz8y92lzviqwlsi6lzk33-segger-jlink-armv7l-unknown-linux-gnueabihf-810/lib/libjlinkarm.so.8.10.0
---
 pkgs/by-name/se/segger-jlink/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/segger-jlink/package.nix b/pkgs/by-name/se/segger-jlink/package.nix
index ac5ec4c97d8c..6d186093fcbd 100644
--- a/pkgs/by-name/se/segger-jlink/package.nix
+++ b/pkgs/by-name/se/segger-jlink/package.nix
@@ -68,9 +68,13 @@ stdenv.mkDerivation {
       copyDesktopItems
     ];
 
-  buildInputs = lib.optionals (!headless) [
-    qt4-bundled
-  ];
+  buildInputs =
+    [
+      (lib.getLib stdenv.cc.cc)
+    ]
+    ++ lib.optionals (!headless) [
+      qt4-bundled
+    ];
 
   # Udev is loaded late at runtime
   appendRunpaths = [
