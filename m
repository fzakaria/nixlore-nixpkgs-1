From: "yzx9" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openctm: fix darwin support
Date: Sun, 27 Oct 2024 12:27:34 +0000
Message-ID: <351642.patch.f9081aa62253@nixpkgs.nixlore.dev>
In-Reply-To: <351642@nixpkgs.nixlore.dev>
References: <351642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351642/commits/f9081aa622535dc5dc92097541bde52285a58714
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openctm/package.nix | 35 ++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/openctm/package.nix b/pkgs/by-name/op/openctm/package.nix
index d89640ca8210..bb6bd763ea1d 100644
--- a/pkgs/by-name/op/openctm/package.nix
+++ b/pkgs/by-name/op/openctm/package.nix
@@ -6,6 +6,7 @@
   libglut,
   gtk2,
   libGLU,
+  darwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,18 +27,30 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [
-    libglut
-    gtk2
-    libGLU
-  ];
+  buildInputs =
+    [
+      libglut
+      libGLU
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ gtk2 ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
 
-  postPatch = ''
-    substituteInPlace tools/tinyxml/Makefile.linux \
-      --replace-warn "-Wno-format" "-Wno-format -Wno-format-security"
-    substituteInPlace tools/Makefile.linux \
-      --replace-warn "-lglut" "-lglut -lGL -lGLU"
-  '';
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      substituteInPlace "tools/tinyxml/Makefile.linux" \
+        --replace-warn "-Wno-format" "-Wno-format -Wno-format-security"
+      substituteInPlace "tools/Makefile.linux" \
+        --replace-warn "-lglut" "-lglut -lGL -lGLU"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      substituteInPlace "lib/Makefile.macosx" \
+                        "tools/Makefile.macosx" \
+                        "tools/jpeg/makefile.macosx" \
+                        "tools/zlib/Makefile.macosx" \
+        --replace-warn "gcc" "${stdenv.cc.targetPrefix}cc"
+      substituteInPlace "lib/Makefile.macosx" "tools/Makefile.macosx" "tools/tinyxml/Makefile.macosx" \
+        --replace-warn "g++" "${stdenv.cc.targetPrefix}c++"
+    '';
 
   makeFlags = [
     "BINDIR=$(bin)/bin/"
