From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] olm: unbreak on clang
Date: Fri, 02 May 2025 13:30:44 +0000
Message-ID: <403630.patch.f424399a6279@nixpkgs.nixlore.dev>
In-Reply-To: <403630@nixpkgs.nixlore.dev>
References: <403630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403630/commits/f424399a6279b3ae05e905ccf75522be61261c2c
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/olm/package.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ol/olm/package.nix b/pkgs/by-name/ol/olm/package.nix
index 0eded23b94fe..ec0aeb705e6c 100644
--- a/pkgs/by-name/ol/olm/package.nix
+++ b/pkgs/by-name/ol/olm/package.nix
@@ -21,11 +21,18 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
-  postPatch = ''
-    substituteInPlace olm.pc.in \
-      --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
-      --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
-  '';
+  postPatch =
+    ''
+      substituteInPlace olm.pc.in \
+        --replace '$'{exec_prefix}/@CMAKE_INSTALL_LIBDIR@ @CMAKE_INSTALL_FULL_LIBDIR@ \
+        --replace '$'{prefix}/@CMAKE_INSTALL_INCLUDEDIR@ @CMAKE_INSTALL_FULL_INCLUDEDIR@
+    ''
+    # Clang 19 has become more strict about assigning to const variables
+    # Patch from https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=281497
+    + lib.optionalString (stdenv.cc.isClang && lib.versionAtLeast stdenv.cc.version "19") ''
+      substituteInPlace include/olm/list.hh \
+        --replace-fail "T * const other_pos = other._data;" "T const * other_pos = other._data;"
+    '';
 
   meta = with lib; {
     description = "Implements double cryptographic ratchet and Megolm ratchet";
