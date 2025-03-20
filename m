From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] lib/modules: add _internal to valueMeta of checkedAndMerged
Date: Thu, 20 Mar 2025 11:42:49 +0000
Message-ID: <391544.patch.bb0bd3d41349@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544/commits/bb0bd3d41349fd1ecabba07ed94741dcb81bf062
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 13844feb303f..3330579952de 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1200,9 +1200,19 @@ let
       )
         (
           if type.merge ? v2 then
-            type.merge.v2 {
-              inherit loc;
-              defs = defsFinal;
+            let
+              r = type.merge.v2 {
+                inherit loc;
+                defs = defsFinal;
+              };
+            in
+            r
+            // {
+              valueMeta = r.valueMeta // {
+                _internal = {
+                  inherit type;
+                };
+              };
             }
           else
             {
@@ -1621,13 +1631,11 @@ let
         New option path as list of strings.
       */
       to,
-
       /**
         Release number of the first release that contains the rename, ignoring backports.
         Set it to the upcoming release, matching the nixpkgs/.version file.
       */
       sinceRelease,
-
     }:
     doRename {
       inherit from to;
