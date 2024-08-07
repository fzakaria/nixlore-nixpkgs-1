From: "Rodney Marsh" <rodney.marsh@iress.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonar-scanner-cli: 4.7.0.2747 -> 6.1.0.4477
Date: Wed, 07 Aug 2024 05:20:01 +0000
Message-ID: <332905.patch.746ac4d0718d@nixpkgs.nixlore.dev>
In-Reply-To: <332905@nixpkgs.nixlore.dev>
References: <332905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332905/commits/746ac4d0718d140e617e19c21291e4b683186ab2
X-GitHub-Login: RodneyMarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to use the jre-less platform-agnostic binary.
---
 .../security/sonar-scanner-cli/default.nix    | 36 ++++++-------------
 1 file changed, 11 insertions(+), 25 deletions(-)

diff --git a/pkgs/tools/security/sonar-scanner-cli/default.nix b/pkgs/tools/security/sonar-scanner-cli/default.nix
index b97a2bc3a105..6d547e63f4f4 100644
--- a/pkgs/tools/security/sonar-scanner-cli/default.nix
+++ b/pkgs/tools/security/sonar-scanner-cli/default.nix
@@ -1,28 +1,18 @@
-{ stdenv, lib, fetchurl, unzip, jre }:
+{ stdenv, lib, fetchzip, unzip, jre }:
 
-let
-
-  version = "4.7.0.2747";
-
-  sonarScannerArchPackage = {
-    "x86_64-linux" = {
-      url = "https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-${version}-linux.zip";
-      sha256 = "0qy97lcn9nfwg0x32v9x5kh5jswnjyw3wpvxj45z7cddlj2is4iy";
-    };
-    "x86_64-darwin" = {
-      url = "https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-${version}-macosx.zip";
-      sha256 = "0f8km7wqkw09g01l03kcrjgvq7b6xclzpvb5r64ymsmrc39p0ylp";
-    };
-  };
-
-in stdenv.mkDerivation rec {
-  inherit version;
+stdenv.mkDerivation rec {
   pname = "sonar-scanner-cli";
+  version = "6.1.0.4477";
 
-  src = fetchurl sonarScannerArchPackage.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+  src = fetchzip {
+    url = "https://binaries.sonarsource.com/Distribution/sonar-scanner-cli/sonar-scanner-cli-${version}.zip";
+    sha256 = "sha256-af5B5YUS0qph+ZyVYzbI4GBFNweg2xOoZvfjd3Bmrag=";
+  };
 
   nativeBuildInputs = [ unzip ];
 
+  env.JAVA_HOME = lib.getBin jre;
+
   installPhase = ''
     mkdir -p $out/lib
     cp -r lib/* $out/lib/
@@ -32,16 +22,12 @@ in stdenv.mkDerivation rec {
     cp conf/* $out/conf/
   '';
 
-  fixupPhase = ''
-    substituteInPlace $out/bin/sonar-scanner \
-      --replace "\$sonar_scanner_home/jre" "${lib.getBin jre}"
-  '';
-
   meta = with lib; {
     homepage = "https://github.com/SonarSource/sonar-scanner-cli";
     description = "SonarQube Scanner used to start code analysis";
     license = licenses.gpl3Plus;
+    mainProgram = "sonar-scanner";
     maintainers = with maintainers; [ peterromfeldhk ];
-    platforms = builtins.attrNames sonarScannerArchPackage;
+    platforms = [ "aarch64-darwin" "aarch64-linux" "x86_64-darwin" "x86_64-linux" ];
   };
 }
