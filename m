From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] spliit: refactor installPhase
Date: Sun, 30 Mar 2025 14:08:22 +0000
Message-ID: <394621.patch.d64e193213dd@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/d64e193213dd6ff556b3fbd251a44eb442629528
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spliit/package.nix | 29 ++++++++++++++---------------
 1 file changed, 14 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/sp/spliit/package.nix b/pkgs/by-name/sp/spliit/package.nix
index 109e833a0044..e90d03865736 100644
--- a/pkgs/by-name/sp/spliit/package.nix
+++ b/pkgs/by-name/sp/spliit/package.nix
@@ -39,30 +39,29 @@ buildNpmPackage rec {
     NEXT_TELEMETRY_DISABLED = 1;
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp -r .next $out/.next
-    cp -r public $out/public
-    cp package*.json $out/
-    cp next.config.mjs $out/
-    cp -r prisma $out/prisma
-    cp -r node_modules $out/
+  postBuild = ''
+    rm -r .next/cache
+  '';
 
-    makeWrapper $out/node_modules/.bin/next $out/bin/spliit \
-      --chdir $out \
+  postInstall = ''
+    cp -r .next $out/lib/node_modules/spliit2/
+    rm -r $out/lib/node_modules/spliit2/{scripts,src}
+    makeWrapper $out/lib/node_modules/spliit2/node_modules/.bin/next $out/bin/spliit \
+      --chdir $out/lib/node_modules/spliit2 \
       --set PRISMA_SCHEMA_ENGINE_BINARY ${lib.getExe' prisma-engines "schema-engine"} \
       --set PRISMA_QUERY_ENGINE_BINARY ${lib.getExe' prisma-engines "query-engine"} \
       --set PRISMA_QUERY_ENGINE_LIBRARY ${lib.getLib prisma-engines}/lib/libquery_engine.node \
-      --run "node_modules/.bin/prisma migrate deploy" \
+      --run "$out/lib/node_modules/spliit2/node_modules/.bin/prisma migrate deploy" \
       --add-flags start \
-
-    runHook postInstall
   '';
 
   # Skip postinstall which runs prisma commands
   npmFlags = [ "--ignore-scripts" ];
+  npmPruneFlags = [
+    "--ignore-scripts"
+    "--omit=optional"
+    "--omit=dev"
+  ];
 
   passthru.tests = {
     spliit = nixosTests.spliit;
