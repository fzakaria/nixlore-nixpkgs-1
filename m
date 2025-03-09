From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mpvScripts.buildLua: add a `runtime-dependencies` option
Date: Sun, 09 Mar 2025 15:51:34 +0000
Message-ID: <388458.patch.e2596ac22d42@nixpkgs.nixlore.dev>
In-Reply-To: <388458@nixpkgs.nixlore.dev>
References: <388458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388458/commits/e2596ac22d4211b3c070f9e518d7b4dc087edc9b
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mpv/scripts/buildLua.nix             | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
index 6d6831c1621b..822950ffc9b7 100644
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ b/pkgs/applications/video/mpv/scripts/buildLua.nix
@@ -24,6 +24,7 @@ lib.makeOverridable (
       {
         pname,
         extraScripts ? [ ],
+        runtime-dependencies ? [ ],
         ...
       }@args:
       let
@@ -75,9 +76,20 @@ lib.makeOverridable (
           runHook postInstall
         '';
 
-        passthru = {
-          inherit scriptName;
-        };
+        passthru =
+          {
+            inherit scriptName;
+          }
+          // lib.optionalAttrs (runtime-dependencies != [ ]) {
+            extraWrapperArgs =
+              [
+                "--prefix"
+                "PATH"
+                ":"
+              ]
+              ++ (map lib.makeBinPath runtime-dependencies)
+              ++ args.passthru.extraWrapperArgs or [ ];
+          };
         meta =
           {
             platforms = lib.platforms.all;
