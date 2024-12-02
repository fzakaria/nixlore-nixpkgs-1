From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] cplex: put openjdk in nativeBuildInputs
Date: Mon, 02 Dec 2024 14:19:31 +0000
Message-ID: <361105.patch.9351aae45269@nixpkgs.nixlore.dev>
In-Reply-To: <361105@nixpkgs.nixlore.dev>
References: <361105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361105/commits/9351aae45269f888708711d25e2fd8e60a7a7e7c
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
