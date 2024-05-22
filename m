From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] fider-server: minor update
Date: Wed, 22 May 2024 15:52:03 +0000
Message-ID: <313713.patch.cabc1442bf15@nixpkgs.nixlore.dev>
In-Reply-To: <313713@nixpkgs.nixlore.dev>
References: <313713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313713/commits/cabc1442bf15041237f199c8cfb8dea527d2b1cd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fider/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
index 90be4210db38..953f7e862374 100644
--- a/pkgs/by-name/fi/fider/package.nix
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -103,13 +103,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out
-
-    cp -r locale $out/
-    cp -r views $out/
-    cp -r migrations $out/
-    cp -r ${server}/bin $out/
-    ls -la ${frontend}
-    cp -r ${frontend}/* $out/
+    cp -r locale views migrations ${server}/* ${frontend}/* $out/
 
     runHook postInstall
   '';
