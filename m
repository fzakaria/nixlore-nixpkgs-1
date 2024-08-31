From: "ilaumjd" <ilaumjd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.5
Date: Sat, 31 Aug 2024 04:17:55 +0000
Message-ID: <338533.patch.c8ea4284150b@nixpkgs.nixlore.dev>
In-Reply-To: <338533@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533/commits/c8ea4284150b3e6591c45c05ee00d61d11edac9e
X-GitHub-Login: ilaumjd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/swiftformat/default.nix | 63 ++++++++++---------
 1 file changed, 34 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/tools/swiftformat/default.nix b/pkgs/development/tools/swiftformat/default.nix
index 317f0ee41617..f5c355d161c7 100644
--- a/pkgs/development/tools/swiftformat/default.nix
+++ b/pkgs/development/tools/swiftformat/default.nix
@@ -1,45 +1,50 @@
-{ stdenv, lib, fetchFromGitHub }:
-
-# This derivation is impure: it relies on an Xcode toolchain being installed
-# and available in the expected place. The values of sandboxProfile and
-# hydraPlatforms are copied pretty directly from the MacVim derivation, which
-# is also impure.
-
+{
+  stdenv,
+  lib,
+  fetchurl,
+  unzip,
+  swiftformat,
+  testers,
+}:
+
+let
+  srcName = if stdenv.isDarwin then "swiftformat" else "swiftformat_linux";
+in
 stdenv.mkDerivation rec {
   pname = "swiftformat";
-  version = "0.47.10";
-
-  src = fetchFromGitHub {
-    owner = "nicklockwood";
-    repo = "SwiftFormat";
-    rev = version;
-    sha256 = "1gqxpymbhpmap0i2blg9akarlql4mkzv45l4i212gsxcs991b939";
+  version = "0.54.5";
+
+  src = fetchurl {
+    url = "https://github.com/nicklockwood/SwiftFormat/releases/download/${version}/${srcName}.zip";
+    hash =
+      if stdenv.isDarwin then
+        "sha256-R8GziLeWlJT2cPHhIzD3SBE2IvZsnh8xacYXXKgHfWc="
+      else
+        "sha256-Uf09R6MpWdRy0CldGZswq24l4MyvNQ26fE47DvX9ypA=";
   };
 
-  preConfigure = "LD=$CC";
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
 
-  buildPhase = ''
-    /usr/bin/xcodebuild -project SwiftFormat.xcodeproj \
-      -scheme "SwiftFormat (Command Line Tool)" \
-      CODE_SIGN_IDENTITY= SYMROOT=build OBJROOT=build
-  '';
+  nativeBuildInputs = [ unzip ];
 
-  installPhase = ''
-    install -D -m 0555 build/Release/swiftformat $out/bin/swiftformat
-  '';
+  sourceRoot = ".";
 
-  sandboxProfile = ''
-    (allow file-read* file-write* process-exec mach-lookup)
-    ; block homebrew dependencies
-    (deny file-read* file-write* process-exec mach-lookup (subpath "/usr/local") (with no-log))
+  unpackPhase = ''
+    unzip -j $src ${srcName}
+    mkdir -p $out/bin
+    mv ${srcName} $out/bin/swiftformat
   '';
 
+  passthru.tests.version = testers.testVersion { package = swiftformat; };
+
   meta = with lib; {
     description = "Code formatting and linting tool for Swift";
     homepage = "https://github.com/nicklockwood/SwiftFormat";
     license = licenses.mit;
     maintainers = [ maintainers.bdesham ];
-    platforms = platforms.darwin;
-    hydraPlatforms = [];
+    platforms = platforms.darwin ++ [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
