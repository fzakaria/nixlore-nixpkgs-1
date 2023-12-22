From: "Trent Small" <sixstring982@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ocamlPackages.riot: 0.0.5 -> 0.0.6
Date: Fri, 22 Dec 2023 19:57:34 +0000
Message-ID: <276121.patch.4064a4170011@nixpkgs.nixlore.dev>
In-Reply-To: <276121@nixpkgs.nixlore.dev>
References: <276121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276121/commits/4064a4170011c793e9a8702f193174c99246488e
X-GitHub-Login: Sixstring982
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/riot/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/riot/default.nix b/pkgs/development/ocaml-modules/riot/default.nix
index e830e7034e10..16929ecbc227 100644
--- a/pkgs/development/ocaml-modules/riot/default.nix
+++ b/pkgs/development/ocaml-modules/riot/default.nix
@@ -1,8 +1,11 @@
-{ lib
-, bigstringaf
+{ bigstringaf
 , buildDunePackage
 , fetchurl
 , iomux
+, lib
+, mdx
+, pkgs
+, poll
 , ptime
 , telemetry
 , uri
@@ -10,18 +13,22 @@
 
 buildDunePackage rec {
   pname = "riot";
-  version = "0.0.5";
+  version = "0.0.6";
 
   minimalOCamlVersion = "5.1";
 
   src = fetchurl {
     url = "https://github.com/leostera/riot/releases/download/${version}/riot-${version}.tbz";
-    hash = "sha256-Abe4LMxlaxK3MVlg2d8X60aCuPGvaOn+4zFx/uH5z4g=";
+    hash = "sha256-dhjnCYW+gYpwlIYQAotivyohcOq1DwzvPYqhvIZsXe0=";
   };
 
+  checkInputs = [ mdx ];
+  nativeCheckInputs = [ mdx.bin ];
+
   propagatedBuildInputs = [
     bigstringaf
     iomux
+    poll
     ptime
     telemetry
     uri
@@ -34,6 +41,6 @@ buildDunePackage rec {
     homepage = "https://github.com/leostera/riot";
     changelog = "https://github.com/leostera/riot/blob/${version}/CHANGES.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ marsam ];
+    maintainers = with lib.maintainers; [ marsam sixstring982 ];
   };
 }
