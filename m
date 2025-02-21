From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qscintilla: fix library linking on darwin
Date: Fri, 21 Feb 2025 16:13:51 +0000
Message-ID: <383983.patch.a1cbe4236b0e@nixpkgs.nixlore.dev>
In-Reply-To: <383983@nixpkgs.nixlore.dev>
References: <383983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383983/commits/a1cbe4236b0e3db2245a459172c7bd21b719a4c2
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qscintilla/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/qscintilla/default.nix b/pkgs/development/libraries/qscintilla/default.nix
index 91d349d3eb31..d847fb53c3bf 100644
--- a/pkgs/development/libraries/qscintilla/default.nix
+++ b/pkgs/development/libraries/qscintilla/default.nix
@@ -32,9 +32,13 @@ stdenv.mkDerivation rec {
 
   # Make sure that libqscintilla2.so is available in $out/lib since it is expected
   # by some packages such as sqlitebrowser
-  postFixup = ''
-    ln -s $out/lib/libqscintilla2_qt5.so $out/lib/libqscintilla2.so
-  '';
+  postFixup =
+    let
+      libExt = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      ln -s $out/lib/libqscintilla2_qt5${libExt} $out/lib/libqscintilla2${libExt}
+    '';
 
   dontWrapQtApps = true;
 
