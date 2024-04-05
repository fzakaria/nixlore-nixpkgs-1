From: "Giel van Schijndel" <giel@mortis.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] factorio: use requireFile instead of rolling our own error handling
Date: Fri, 05 Apr 2024 11:34:31 +0000
Message-ID: <301816.patch.ac3d33923862@nixpkgs.nixlore.dev>
In-Reply-To: <301816@nixpkgs.nixlore.dev>
References: <301816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301816/commits/ac3d33923862c698ffac004a3dfe4c2d7cfcb44b
X-GitHub-Login: muggenhor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/default.nix | 51 +++++++++++++++------------------
 1 file changed, 23 insertions(+), 28 deletions(-)

diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
index dbad8e8ae3f7..e477850671ed 100644
--- a/pkgs/games/factorio/default.nix
+++ b/pkgs/games/factorio/default.nix
@@ -16,6 +16,7 @@
 , makeDesktopItem
 , makeWrapper
 , releaseType
+, requireFile
 , stdenv
 , wayland
 
@@ -60,7 +61,7 @@ let
 
     Alternatively, instead of providing the username+token, you may manually
     download the release through https://factorio.com/download , then add it to
-    the store using e.g.:
+    the Nix store using e.g.:
 
       releaseType=${releaseType}
       version=${version}
@@ -105,34 +106,28 @@ let
       if !needsAuth then
         fetchurl { inherit name url sha256; }
       else
-        (lib.overrideDerivation
-          (fetchurl {
-            inherit name url sha256;
-            curlOptsList = [
-              "--get"
-              "--data-urlencode"
-              "username@username"
-              "--data-urlencode"
-              "token@token"
-            ];
-          })
-          (_: {
-            # This preHook hides the credentials from /proc
-            preHook =
-              if username != "" && token != "" then ''
-                echo -n "${username}" >username
-                echo -n "${token}"    >token
-              '' else ''
-                # Deliberately failing since username/token was not provided, so we can't fetch.
-                # We can't use builtins.throw since we want the result to be used if the tar is in the store already.
-                exit 1
+        (if username != "" && token != "" then
+          (lib.overrideDerivation
+            (fetchurl {
+              inherit name url sha256;
+              curlOptsList = [
+                "--get"
+                "--data-urlencode"
+                "username@username"
+                "--data-urlencode"
+                "token@token"
+              ];
+            })
+            (_: {
+              # This preHook hides the credentials from /proc
+              preHook = ''
+                  echo -n "${username}" >username
+                  echo -n "${token}"    >token
               '';
-            failureHook = ''
-              cat <<EOF
-              ${helpMsg version}
-              EOF
-            '';
-          }));
+            })) else requireFile {
+              inherit name sha256;
+              message = helpMsg version;
+            });
   };
 
   configBaseCfg = ''
