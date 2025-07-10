From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rundeck-cli: switch jre_minimal to jre
Date: Thu, 10 Jul 2025 11:01:08 +0000
Message-ID: <424017.patch.24f12b2bf93a@nixpkgs.nixlore.dev>
In-Reply-To: <424017@nixpkgs.nixlore.dev>
References: <424017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424017/commits/24f12b2bf93a9d6a7897d35c96f8b89ec55d000b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rundeck-cli/package.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ru/rundeck-cli/package.nix b/pkgs/by-name/ru/rundeck-cli/package.nix
index 7de143781188..8210dec88f80 100644
--- a/pkgs/by-name/ru/rundeck-cli/package.nix
+++ b/pkgs/by-name/ru/rundeck-cli/package.nix
@@ -3,16 +3,11 @@
   stdenv,
   fetchurl,
   makeBinaryWrapper,
-  jre11_minimal,
-  jdk11_headless,
+  temurin-jre-bin-11,
   versionCheckHook,
   nix-update-script,
 }:
-let
-  jre11_minimal_headless = jre11_minimal.override {
-    jdk = jdk11_headless;
-  };
-in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "rundeck-cli";
   version = "2.0.9";
@@ -23,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
-  buildInputs = [ jre11_minimal_headless ];
+  buildInputs = [ temurin-jre-bin-11 ];
 
   dontUnpack = true;
 
@@ -34,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp $src $out/share/rundeck-cli/rundeck-cli.jar
 
     mkdir -p $out/bin
-    makeWrapper ${lib.getExe jre11_minimal_headless} $out/bin/rd \
+    makeWrapper ${lib.getExe temurin-jre-bin-11} $out/bin/rd \
       --add-flags "-jar $out/share/rundeck-cli/rundeck-cli.jar"
 
     runHook postInstall
