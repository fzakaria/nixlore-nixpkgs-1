From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] cplex: put openjdk in nativeBuildInputs
Date: Mon, 16 Dec 2024 16:18:46 +0000
Message-ID: <365641.patch.1bb237538f1b@nixpkgs.nixlore.dev>
In-Reply-To: <365641@nixpkgs.nixlore.dev>
References: <365641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365641/commits/1bb237538f1b98195e75c15c0b7d6bf07f69c687
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9351aae45269f888708711d25e2fd8e60a7a7e7c)
---
 pkgs/applications/science/math/cplex/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index 01309b6db7c3..70f5cbbb266a 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -26,8 +26,8 @@ stdenv.mkDerivation rec {
     else
       releasePath;
 
-  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
-  buildInputs = [ openjdk gtk2 xorg.libXtst glibcLocales ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper openjdk ];
+  buildInputs = [ gtk2 xorg.libXtst glibcLocales ];
 
   unpackPhase = "cp $src $name";
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     runHook preBuild
 
      export JAVA_TOOL_OPTIONS=-Djdk.util.zip.disableZip64ExtraFieldValidation=true
-     sh $name LAX_VM ${openjdk}/bin/java -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out
+    sh $name LAX_VM "$(command -v java)" -i silent -DLICENSE_ACCEPTED=TRUE -DUSER_INSTALL_DIR=$out
 
     runHook postBuild
   '';
