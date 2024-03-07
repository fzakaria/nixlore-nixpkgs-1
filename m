From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] treewide: refactor to use darwin.installBinaryPackage (utm)
Date: Thu, 07 Mar 2024 05:14:55 +0000
Message-ID: <293961.patch.795d0137a07a@nixpkgs.nixlore.dev>
In-Reply-To: <293961@nixpkgs.nixlore.dev>
References: <293961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293961/commits/795d0137a07a10e68bd3d48ace0d1828ad7cac16
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/utm/default.nix | 20 +++++++-------------
 pkgs/top-level/all-packages.nix         |  2 --
 pkgs/top-level/darwin-packages.nix      |  2 ++
 3 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/os-specific/darwin/utm/default.nix b/pkgs/os-specific/darwin/utm/default.nix
index 50f84a254dfc..be6b2f69a14e 100644
--- a/pkgs/os-specific/darwin/utm/default.nix
+++ b/pkgs/os-specific/darwin/utm/default.nix
@@ -1,11 +1,11 @@
 { lib
-, undmg
 , makeWrapper
 , fetchurl
 , stdenvNoCC
+, darwin
 }:
 
-stdenvNoCC.mkDerivation rec {
+darwin.installBinaryPackage rec {
   pname = "utm";
   version = "4.4.5";
 
@@ -14,23 +14,18 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-FlIPSWqY2V1akd/InS6BPEBfc8pomJ8jgDns7wvaOm8=";
   };
 
-  nativeBuildInputs = [ undmg makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
 
-  sourceRoot = ".";
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/Applications
-    cp -r *.app $out/Applications
+  appName = "UTM.app";
+  sourceRoot = "UTM";
 
+  postaInstall = ''
     mkdir -p $out/bin
     for bin in $out/Applications/UTM.app/Contents/MacOS/*; do
       # Symlinking `UTM` doesn't work; seems to look for files in the wrong
       # place
       makeWrapper $bin "$out/bin/$(basename $bin)"
     done
-
-    runHook postInstall
   '';
 
   meta = with lib; {
@@ -57,11 +52,10 @@ stdenvNoCC.mkDerivation rec {
       See https://docs.getutm.app/ for more information.
     '';
     homepage = "https://mac.getutm.app/";
-    changelog = "https://github.com/utmapp/${pname}/releases/tag/v${version}";
+    changelog = "https://github.com/utmapp/utm/releases/tag/v${version}";
     mainProgram = "UTM";
     license = licenses.asl20;
     platforms = platforms.darwin; # 11.3 is the minimum supported version as of UTM 4.
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     maintainers = with maintainers; [ rrbutani wegank ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 480f53800aaf..cc92117f36b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35702,8 +35702,6 @@ with pkgs;
 
   uwimap = callPackage ../tools/networking/uwimap { };
 
-  utm = callPackage ../os-specific/darwin/utm { };
-
   utox = callPackage ../applications/networking/instant-messengers/utox { };
 
   valentina = libsForQt5.callPackage ../applications/misc/valentina { };
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 8f7fbb956b7c..090b2ba87636 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -192,6 +192,8 @@ impure-cmds // appleSourcePackages // chooseLibs // {
 
   trash = callPackage ../os-specific/darwin/trash { };
 
+  utm = callPackage ../os-specific/darwin/utm { };
+
   xattr = pkgs.python3Packages.callPackage ../os-specific/darwin/xattr { };
 
   inherit (pkgs.callPackages ../os-specific/darwin/xcode { })
