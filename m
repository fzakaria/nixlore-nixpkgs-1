From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onboard: fix cross build
Date: Sat, 11 Jan 2025 13:12:42 +0000
Message-ID: <372927.patch.f0283774caf0@nixpkgs.nixlore.dev>
In-Reply-To: <372927@nixpkgs.nixlore.dev>
References: <372927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372927/commits/f0283774caf011a78ee73459ee590b1e030a42f5
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onboard/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 1db2da7e1d48..14f0cc15882f 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -1,6 +1,7 @@
 {
   fetchurl,
   fetchpatch,
+  stdenv,
   lib,
   substituteAll,
   aspellWithDicts,
@@ -79,6 +80,7 @@ python3.pkgs.buildPythonApplication rec {
     intltool
     pkg-config
     wrapGAppsHook3
+    python3.pkgs.setuptools
   ];
 
   buildInputs = [
@@ -140,9 +142,10 @@ python3.pkgs.buildPythonApplication rec {
 
     chmod -x ./scripts/sokSettings.py
 
-    patchShebangs .
+    patchShebangs --host Onboard/ onboard-settings onboard
 
     substituteInPlace setup.py \
+      --replace-fail "pkg-config" "${stdenv.cc.targetPrefix}pkg-config" \
       --replace "/etc" "$out/etc"
 
     substituteInPlace  ./Onboard/LanguageSupport.py \
@@ -177,10 +180,13 @@ python3.pkgs.buildPythonApplication rec {
 
   # setuptools to get distutils with python 3.12
   installPhase = ''
-    ${(python3.withPackages (p: [ p.setuptools ])).interpreter} setup.py install --prefix="$out"
-
+    runHook preInstall
+    ${
+      (python3.pythonOnBuildForHost.withPackages (p: [ p.setuptools ])).interpreter
+    } setup.py install --prefix="$out"
     cp onboard-default-settings.gschema.override.example $out/share/glib-2.0/schemas/10_onboard-default-settings.gschema.override
     glib-compile-schemas $out/share/glib-2.0/schemas/
+    runHook postInstall
   '';
 
   # Remove ubuntu icons.
