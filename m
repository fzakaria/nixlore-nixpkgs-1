From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] vencord: fix installPhase hooks
Date: Mon, 05 Aug 2024 08:22:09 +0000
Message-ID: <332423.patch.4e205841fbd5@nixpkgs.nixlore.dev>
In-Reply-To: <332423@nixpkgs.nixlore.dev>
References: <332423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332423/commits/4e205841fbd52e5a496538f644ec5527f77e5225
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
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
 
