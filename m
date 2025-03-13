From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.buildLua: fix `runtime-dependencies` option
Date: Thu, 13 Mar 2025 10:18:38 +0000
Message-ID: <389475.patch.8b08a56f0e94@nixpkgs.nixlore.dev>
In-Reply-To: <389475@nixpkgs.nixlore.dev>
References: <389475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389475/commits/8b08a56f0e940fe45dcef4f8b36871ca26167cad
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/buildLua.nix            | 25 ++++++++-----------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
index 822950ffc9b7..3844a49bcc2d 100644
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ b/pkgs/applications/video/mpv/scripts/buildLua.nix
@@ -76,20 +76,17 @@ lib.makeOverridable (
           runHook postInstall
         '';
 
-        passthru =
-          {
-            inherit scriptName;
-          }
-          // lib.optionalAttrs (runtime-dependencies != [ ]) {
-            extraWrapperArgs =
-              [
-                "--prefix"
-                "PATH"
-                ":"
-              ]
-              ++ (map lib.makeBinPath runtime-dependencies)
-              ++ args.passthru.extraWrapperArgs or [ ];
-          };
+        passthru = {
+          inherit scriptName;
+          extraWrapperArgs =
+            lib.optionals (runtime-dependencies != [ ]) [
+              "--prefix"
+              "PATH"
+              ":"
+              (lib.makeBinPath runtime-dependencies)
+            ] ++ args.passthru.extraWrapperArgs or [ ];
+        };
+
         meta =
           {
             platforms = lib.platforms.all;
