From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] mpvScripts: use `overrideAttrs` instead of `override`
Date: Mon, 04 Dec 2023 17:07:08 +0000
Message-ID: <272088.patch.764f54631c8f@nixpkgs.nixlore.dev>
In-Reply-To: <272088@nixpkgs.nixlore.dev>
References: <272088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272088/commits/764f54631c8fd60ffa965dc8065124353fa1c965
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
index c4210a0ecf1e..d1f35882afb1 100644
--- a/pkgs/applications/video/mpv/scripts/default.nix
+++ b/pkgs/applications/video/mpv/scripts/default.nix
@@ -14,8 +14,8 @@ let
     scriptPath = "share/mpv/scripts/${scriptName}";
     fullScriptPath = "${drv}/${scriptPath}";
 
-  in drv.override { passthru.tests = unionOfDisjoints [
-    (drv.passthru.tests or {})
+  in drv.overrideAttrs (old: { passthru = (old.passthru or {}) // { tests = unionOfDisjoints [
+    (old.passthru.tests or {})
 
     {
       scriptName-is-valid = runCommand "mpvScripts.${name}.passthru.tests.scriptName-is-valid" {
@@ -53,7 +53,7 @@ let
         fi
       '';
     })
-  ]; };
+  ]; }; });
 in
 
 lib.recurseIntoAttrs
