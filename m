From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] blender: reduce usage of `with`
Date: Tue, 05 Mar 2024 14:22:54 +0000
Message-ID: <293514.patch.3a3758db32b0@nixpkgs.nixlore.dev>
In-Reply-To: <293514@nixpkgs.nixlore.dev>
References: <293514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293514/commits/3a3758db32b0cbd8841e77ee0f317f55aac31a96
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When used, ensure the scope is narrow.
https://nix.dev/guides/best-practices#with-scopes
---
 pkgs/applications/misc/blender/default.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index fec04aaa6dbe..309170f7487c 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -281,11 +281,15 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional jackaudioSupport libjack2
     ++ lib.optional spaceNavSupport libspnav;
 
-  pythonPath = with pythonPackages; [
-    numpy
-    requests
-    zstandard
-  ];
+  pythonPath =
+    let
+      ps = pythonPackages;
+    in
+    [
+      ps.numpy
+      ps.requests
+      ps.zstandard
+    ];
 
   # Since some dependencies are built with gcc 6, we need gcc 6's
   # libstdc++ in our RPATH. Sigh.
@@ -368,20 +372,20 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
-  meta = with lib; {
+  meta = {
     description = "3D Creation/Animation/Publishing System";
     homepage = "https://www.blender.org";
     # They comment two licenses: GPLv2 and Blender License, but they
     # say: "We've decided to cancel the BL offering for an indefinite period."
     # OptiX, enabled with cudaSupport, is non-free.
-    license = with licenses; [ gpl2Plus ] ++ optional cudaSupport unfree;
+    license = with lib.licenses; [ gpl2Plus ] ++ lib.optional cudaSupport unfree;
     platforms = [
       "aarch64-linux"
       "x86_64-darwin"
       "x86_64-linux"
     ];
     broken = stdenv.isDarwin;
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       goibhniu
       veprbl
     ];
