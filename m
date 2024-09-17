From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] vencord: fix installPhase hooks
Date: Tue, 17 Sep 2024 11:26:36 +0000
Message-ID: <342513.patch.3b66d78f27d2@nixpkgs.nixlore.dev>
In-Reply-To: <342513@nixpkgs.nixlore.dev>
References: <342513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342513/commits/3b66d78f27d2ccb09c1a1e843763c069f715c273
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
(cherry picked from commit 4e205841fbd52e5a496538f644ec5527f77e5225)
---
 pkgs/by-name/ve/vencord/package.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ve/vencord/package.nix b/pkgs/by-name/ve/vencord/package.nix
index 81e160caff5f..653a2d40491c 100644
--- a/pkgs/by-name/ve/vencord/package.nix
+++ b/pkgs/by-name/ve/vencord/package.nix
@@ -61,15 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  installPhase =
-    if buildWebExtension then
-      ''
-        cp -r dist/chromium-unpacked/ $out
-      ''
-    else
-      ''
-        cp -r dist/ $out
-      '';
+  installPhase = ''
+    runHook preInstall
+
+    cp -r dist/${lib.optionalString buildWebExtension "chromium-unpacked/"} $out
+
+    runHook postInstall
+  '';
 
   passthru.updateScript = nix-update-script { };
 
