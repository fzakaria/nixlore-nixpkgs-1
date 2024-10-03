From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] slweb: 0.9.0 -> 0.10.1
Date: Thu, 03 Oct 2024 09:38:20 +0000
Message-ID: <346125.patch.9763971aba22@nixpkgs.nixlore.dev>
In-Reply-To: <346125@nixpkgs.nixlore.dev>
References: <346125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346125/commits/9763971aba22243d878ba839900dd5f224c3f131
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slweb/package.nix | 28 +++++++++++++---------------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sl/slweb/package.nix b/pkgs/by-name/sl/slweb/package.nix
index c76aef4d0fe4..ceabcd001d1b 100644
--- a/pkgs/by-name/sl/slweb/package.nix
+++ b/pkgs/by-name/sl/slweb/package.nix
@@ -2,36 +2,34 @@
   lib,
   stdenv,
   fetchFromSourcehut,
-  redo-apenwarr,
-  testers,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slweb";
-  version = "0.9.0";
+  version = "0.10.1";
 
   src = fetchFromSourcehut {
     owner = "~strahinja";
     repo = "slweb";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QDHcp5pCmapgOlJpDDyyC12JOfh/biDyF6O+iKGbOGg=";
+    hash = "sha256-AJg8qgbNUKizU0uyTnq9EviIXOUuaGvQowLAyTWhGTY=";
   };
 
-  nativeBuildInputs = [ redo-apenwarr ];
-
-  installPhase = ''
-    runHook preInstall
-    export FALLBACKVER=${finalAttrs.version}
-    PREFIX=$out redo install
-    runHook postInstall
+  postPatch = ''
+    substituteInPlace config.mk \
+      --replace-fail "/usr/local" "$out"
   '';
 
-  enableParallelBuilding = true;
-
-  passthru.tests.version = testers.testVersion {
-    package = finalAttrs.finalPackage;
+  env = {
+    FALLBACKVER = finalAttrs.version;
   };
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
   meta = {
     description = "Static website generator which aims at being simplistic";
     homepage = "https://strahinja.srht.site/slweb/";
