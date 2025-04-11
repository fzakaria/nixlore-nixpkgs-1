From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aporetic: add `meta` attribute
Date: Fri, 11 Apr 2025 04:56:41 +0000
Message-ID: <397867.patch.3280fce72920@nixpkgs.nixlore.dev>
In-Reply-To: <397867@nixpkgs.nixlore.dev>
References: <397867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397867/commits/3280fce729208100762506869d9fc1c3be70aede
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aporetic/package.nix | 27 ++++++++++++++-------------
 1 file changed, 14 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ap/aporetic/package.nix b/pkgs/by-name/ap/aporetic/package.nix
index acfd47d95aca..54b2f4f50673 100644
--- a/pkgs/by-name/ap/aporetic/package.nix
+++ b/pkgs/by-name/ap/aporetic/package.nix
@@ -17,9 +17,9 @@ let
   version = "1.1.0";
   src = fetchFromGitHub {
     owner = "protesilaos";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-5lPViAo9SztOdds6HEmKJpT17tgcxmU/voXDffxTMDI=";
+    repo = "aporetic";
+    tag = version;
+    hash = "sha256-5lPViAo9SztOdds6HEmKJpT17tgcxmU/voXDffxTMDI=";
   };
   privateBuildPlan = src.outPath + "/private-build-plans.toml";
   makeIosevkaFont =
@@ -45,21 +45,22 @@ let
             };
 
             npmDepsHash = "sha256-HeqwpZyHLHdMhd/UfXVBonMu+PhStrLCxAMuP/KuTT8=";
-
-            meta = with lib; {
-              inherit (src.meta) homepage;
-              description = ''
-                Customised build of the Iosevka typeface, with a consistent rounded style and overrides for almost all individual glyphs in both roman (upright) and italic (slanted) variants.
-              '';
-              license = licenses.ofl;
-              platforms = iosevka.meta.platforms;
-              maintainers = [ maintainers.DamienCassou ];
-            };
           }
         );
     });
 in
 symlinkJoin {
   inherit pname version;
+
   paths = (builtins.map makeIosevkaFont sets);
+
+  meta = {
+    inherit (src.meta) homepage;
+    description = ''
+      Custom build of Iosevka with different style and metrics than the default. This is the successor to my "Iosevka Comfy" fonts.
+    '';
+    license = lib.licenses.ofl;
+    platforms = iosevka.meta.platforms;
+    maintainers = [ lib.maintainers.DamienCassou ];
+  };
 }
