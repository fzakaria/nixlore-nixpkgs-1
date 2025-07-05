From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] lightning-terminal: sandboxes tests.litd-app
Date: Sat, 05 Jul 2025 17:42:01 +0000
Message-ID: <422751.patch.7a63ea33e633@nixpkgs.nixlore.dev>
In-Reply-To: <422751@nixpkgs.nixlore.dev>
References: <422751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422751/commits/7a63ea33e6330d52ca5018456080435afed7dec5
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/li/lightning-terminal/package.nix | 42 ++++++++++---------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index 0d14db4f9380..5b0441063f8d 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -10,7 +10,7 @@
   fetchYarnDeps,
   go,
   versionCheckHook,
-  testers,
+  runCommandWith,
   curl,
   lightning-terminal,
   _experimental-update-script-combinators,
@@ -99,24 +99,28 @@ buildGoModule rec {
     versionCheckHook
   ];
 
-  passthru.tests.litd-app = testers.runCommand {
-    name = "test-litd-app";
-    nativeBuildInputs = [
-      curl
-      lightning-terminal
-    ];
-    script = ''
-      litd \
-        --uipassword=12345678 \
-        --insecure-httplisten=127.0.0.1:8080 \
-        --httpslisten= &
-      sleep 2
-      GETindexHTTPCode=$(curl -o /dev/null -w "%{http_code}" -Lvs 127.0.0.1:8080/index.html)
-      if [ "$GETindexHTTPCode" = 200 ]; then
-        touch $out
-      fi
-    '';
-  };
+  passthru.tests.litd-app =
+    runCommandWith
+      {
+        name = "test-litd-app";
+        derivationArgs = {
+          nativeBuildInputs = [
+            curl
+            lightning-terminal
+          ];
+        };
+      }
+      ''
+        litd \
+          --uipassword=12345678 \
+          --insecure-httplisten=127.0.0.1:8080 \
+          --httpslisten= &
+        sleep 2
+        GETindexHTTPCode=$(curl -o /dev/null -w "%{http_code}" -Lvs 127.0.0.1:8080/index.html)
+        if [ "$GETindexHTTPCode" = 200 ]; then
+          touch $out
+        fi
+      '';
 
   # Usage: nix-shell maintainers/scripts/update.nix --argstr package lightning-terminal --argstr commit true
   passthru.updateScript = _experimental-update-script-combinators.sequence [
