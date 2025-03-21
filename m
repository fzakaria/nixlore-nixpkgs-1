From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages: recurseIntoAttrs
Date: Fri, 21 Mar 2025 21:40:19 +0000
Message-ID: <391958.patch.e5571da75df3@nixpkgs.nixlore.dev>
In-Reply-To: <391958@nixpkgs.nixlore.dev>
References: <391958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391958/commits/e5571da75df39f31de9fde333a26041c44bae64f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../web-apps/wordpress/packages/default.nix   | 22 ++++++++++---------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/default.nix b/pkgs/servers/web-apps/wordpress/packages/default.nix
index d874bf3b4db2..a0b64dd245d7 100644
--- a/pkgs/servers/web-apps/wordpress/packages/default.nix
+++ b/pkgs/servers/web-apps/wordpress/packages/default.nix
@@ -184,16 +184,18 @@ let
     }
     // lib.mapAttrs (
       type: pkgs:
-      lib.makeExtensible (
-        _:
-        lib.mapAttrs (
-          pname: data:
-          self.mkOfficialWordpressDerivation {
-            type = lib.removeSuffix "s" type;
-            inherit pname data;
-            license = sourceJson.${type}.${pname};
-          }
-        ) pkgs
+      lib.recurseIntoAttrs (
+        lib.makeExtensible (
+          _:
+          lib.mapAttrs (
+            pname: data:
+            self.mkOfficialWordpressDerivation {
+              type = lib.removeSuffix "s" type;
+              inherit pname data;
+              license = sourceJson.${type}.${pname};
+            }
+          ) pkgs
+        )
       )
     ) generatedJson;
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1fb79a10b39..882d597ebad9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19261,7 +19261,7 @@ with pkgs;
     wordpress_6_7
     ;
 
-  wordpressPackages = (
+  wordpressPackages = recurseIntoAttrs (
     callPackage ../servers/web-apps/wordpress/packages {
       plugins = lib.importJSON ../servers/web-apps/wordpress/packages/plugins.json;
       themes = lib.importJSON ../servers/web-apps/wordpress/packages/themes.json;
