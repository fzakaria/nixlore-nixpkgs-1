From: "Ratchanan Srirattanamet" <peathot@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] actual-server: fix NODE_PATH in the wrapper
Date: Mon, 03 Mar 2025 11:12:36 +0000
Message-ID: <386680.patch.11545ee6f11b@nixpkgs.nixlore.dev>
In-Reply-To: <386680@nixpkgs.nixlore.dev>
References: <386680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386680/commits/11545ee6f11b582858a1e1ff3d5a451e51d9fb98
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

node_modules/ directory is copied into lib/actual, not the derivation
root.
---
 pkgs/by-name/ac/actual-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 673fcad10583..0d3a55d7f7be 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation {
 
     makeWrapper ${lib.getExe nodejs_20} "$out/bin/actual-server" \
       --add-flags "$out/lib/actual/app.js" \
-      --set NODE_PATH "$out/node_modules"
+      --set NODE_PATH "$out/lib/actual/node_modules"
 
     runHook postInstall
   '';
