From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] xosview2: 2.3.2 -> 2.3.3
Date: Fri, 03 Nov 2023 21:19:48 +0000
Message-ID: <265313.patch.1f077fc80b76@nixpkgs.nixlore.dev>
In-Reply-To: <265313@nixpkgs.nixlore.dev>
References: <265313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265313/commits/1f077fc80b760061abf84e49b9f219c323e95bae
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xosview2/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xo/xosview2/package.nix b/pkgs/by-name/xo/xosview2/package.nix
index 7df6f8385939..51d6b685ce42 100644
--- a/pkgs/by-name/xo/xosview2/package.nix
+++ b/pkgs/by-name/xo/xosview2/package.nix
@@ -6,16 +6,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xosview2";
-  version = "2.3.2";
+  version = "2.3.3";
 
   src = fetchurl {
-    url = "mirror://sourceforge/xosview/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-    hash = "sha256-ex1GDBgx9Zzx5tOkZ2IRYskmBh/bUYpRTXHWRoE30vA=";
+    url = "mirror://sourceforge/xosview/xosview2-${finalAttrs.version}.tar.gz";
+    hash = "sha256-kEp6n9KmZ+6sTFyJr1V8Ssq9aZuh69c4U1YIiqvxIxw=";
   };
 
+  outputs = [ "out" "man" ];
+
   buildInputs = [ libX11 ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://xosview.sourceforge.net/index.html";
     description = "Lightweight graphical operating system monitor";
     longDescription = ''
@@ -35,9 +37,9 @@ stdenv.mkDerivation (finalAttrs: {
       connect to it on a network, then you can popup an xosview instance and
       monitor what is going on.
     '';
-    license = with licenses; [ gpl2 bsdOriginal ];
+    license = with lib.licenses; [ gpl2 bsdOriginal ];
     mainProgram = "xosview2";
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = platforms.all;
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (libX11.meta) platforms;
   };
 })
