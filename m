From: "NAHO" <90870942+trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.buildLua: fix buildLua's runtime-dependencies argument
Date: Fri, 18 Apr 2025 23:48:56 +0000
Message-ID: <399888.patch.ded65798a7f3@nixpkgs.nixlore.dev>
In-Reply-To: <399888@nixpkgs.nixlore.dev>
References: <399888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399888/commits/ded65798a7f38eb61d406b4e067d1d9e554b8925
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix buildLua's runtime-dependencies argument to prevent the following
nasty error, introduced in commit e67cceafda6d ("mpvScripts.twitch-chat:
refactor using buildLua's `runtime-dependencies`"):

    error: expected a list but found a set: { [...] }

Fixes: e2596ac22d42 ("mpvScripts.buildLua: add a `runtime-dependencies` option")
---
 pkgs/applications/video/mpv/scripts/buildLua.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
index 822950ffc9b7..b21df5478a3e 100644
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ b/pkgs/applications/video/mpv/scripts/buildLua.nix
@@ -81,14 +81,12 @@ lib.makeOverridable (
             inherit scriptName;
           }
           // lib.optionalAttrs (runtime-dependencies != [ ]) {
-            extraWrapperArgs =
-              [
-                "--prefix"
-                "PATH"
-                ":"
-              ]
-              ++ (map lib.makeBinPath runtime-dependencies)
-              ++ args.passthru.extraWrapperArgs or [ ];
+            extraWrapperArgs = [
+              "--prefix"
+              "PATH"
+              ":"
+              (lib.makeBinPath runtime-dependencies)
+            ] ++ args.passthru.extraWrapperArgs or [ ];
           };
         meta =
           {
