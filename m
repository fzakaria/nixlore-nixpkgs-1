From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/18] quirc: fix build for FreeBSD
Date: Wed, 05 Mar 2025 08:22:19 +0000
Message-ID: <387230.patch.9052f5223a59@nixpkgs.nixlore.dev>
In-Reply-To: <387230@nixpkgs.nixlore.dev>
References: <387230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387230/commits/9052f5223a595a28d6e5f5aea0162776698d223e
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quirc/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qu/quirc/package.nix b/pkgs/by-name/qu/quirc/package.nix
index 0251561a2262..f20be686b7c1 100644
--- a/pkgs/by-name/qu/quirc/package.nix
+++ b/pkgs/by-name/qu/quirc/package.nix
@@ -56,8 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-WLQK7vy34VmgJzppTnRjAcZoSGWVaXQSaGq9An8W0rw=";
       })
     ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Disable building of linux-only demos on darwin systems
+    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+      # Disable building of linux-only demos on non-linux systems
       ./0001-Don-t-build-demos.patch
     ];
 
@@ -84,9 +84,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small QR code decoding library";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux ++ [
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
+    platforms = lib.platforms.unix;
   };
 })
