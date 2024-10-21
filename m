From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kindle Comic Converter (kcc) : 5.5.1 -> 7.3.3
Date: Mon, 21 Oct 2024 19:07:33 +0000
Message-ID: <323382.r2383064992@nixpkgs.nixlore.dev>
In-Reply-To: <323382@nixpkgs.nixlore.dev>
References: <323382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323382#pullrequestreview-2383064992
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for updating kcc. See below for some suggestions to improve the package definition.
```diff
diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
index abbb9a5500c3..2103a2a1e146 100644
--- a/pkgs/applications/graphics/kcc/default.nix
+++ b/pkgs/applications/graphics/kcc/default.nix
@@ -1,33 +1,31 @@
 { lib
-, mkDerivationWith
-, python3
+, stdenv
 , python3Packages
-, fetchPypi
 , fetchFromGitHub
 , p7zip
 , archiveSupport ? true
-, cmake
 , mozjpeg
+, qt6
 }:
-mkDerivationWith python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "kcc";
-  version = "6.1.0";
+  version = "6.2.0";
 
   src = fetchFromGitHub {
     owner = "ciromattia";
     repo = "${pname}";
     rev = "v${version}";
-    hash = "sha256-CU068e7fLPn0hW+yfm1qRp8bX8/jvAYz2g715CIHa/Q=";
+    hash = "sha256-61P4rsPRUJVrqv0xegxohRu7Yr8goSk7ElFV37GAYe8=";
   };
 
   nativeBuildInputs = with python3Packages; [
-    pip
+    qt6.wrapQtAppsHook
   ];
 
-  propagatedBuildInputs = with python3Packages ; [
-    p7zip
+  buildInputs = lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
+
+  propagatedBuildInputs = with python3Packages; [
     pillow
-    pyqt5
     psutil
     python-slugify
     raven
@@ -36,12 +34,11 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     mozjpeg_lossless_optimization
     distro
     pyside6
+    packaging
   ];
 
-  qtWrapperArgs = lib.optionals archiveSupport [ "--prefix" "PATH" ":" "${ lib.makeBinPath [ p7zip ] }" ];
-
-  postFixup = ''
-    wrapProgram $out/bin/kcc "''${qtWrapperArgs[@]}"
+  preFixup = lib.optionalString archiveSupport ''
+    qtWrapperArgs+=(--prefix PATH : "${ lib.makeBinPath [ p7zip ] }")
   '';
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 181ac0979518..5af125c3d7a5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17804,7 +17804,7 @@ with pkgs;
 
   kcat = callPackage ../development/tools/kcat { };
 
-  kcc = libsForQt5.callPackage ../applications/graphics/kcc { };
+  kcc = callPackage ../applications/graphics/kcc { };
 
   kcgi = callPackage ../development/web/kcgi { };

```
