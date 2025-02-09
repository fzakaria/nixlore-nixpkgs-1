From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proton-ge-bin: refactor
Date: Sun, 09 Feb 2025 18:20:59 +0000
Message-ID: <380692.patch.ec58cf302a89@nixpkgs.nixlore.dev>
In-Reply-To: <380692@nixpkgs.nixlore.dev>
References: <380692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380692/commits/ec58cf302a89045c25c7e38db5b4816f123a3d63
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit c2918476e43dab5295704840a167592c6e7b2ebd)
---
 pkgs/by-name/pr/proton-ge-bin/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
index c9d54ff40787..ff016cf471d6 100644
--- a/pkgs/by-name/pr/proton-ge-bin/package.nix
+++ b/pkgs/by-name/pr/proton-ge-bin/package.nix
@@ -13,13 +13,17 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-1twCv81KO1fcRcIb4H7VtAjtcKrX+DymsYdf885eOWo=";
   };
 
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
   outputs = [
     "out"
     "steamcompattool"
   ];
 
-  buildCommand = ''
-    runHook preBuild
+  installPhase = ''
+    runHook preInstall
 
     # Make it impossible to add to an environment. You should use the appropriate NixOS option.
     # Also leave some breadcrumbs in the file.
@@ -30,10 +34,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     rm $steamcompattool/{compatibilitytool.vdf,proton,version}
     cp $src/{compatibilitytool.vdf,proton,version} $steamcompattool
 
-    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/compatibilitytool.vdf
-    sed -i -r 's|GE-Proton[0-9]*-[0-9]*|GE-Proton|' $steamcompattool/proton
+    runHook postInstall
+  '';
 
-    runHook postBuild
+  preFixup = ''
+    substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
+      --replace-fail "${finalAttrs.version}" "GE-Proton"
+    substituteInPlace "$steamcompattool/proton" \
+      --replace-fail "${finalAttrs.version}" "GE-Proton"
   '';
 
   /*
