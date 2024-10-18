From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.amaranth-soc: 0.1a-unstable-2024-06-10 -> 0.1a-unstable-2024-10-12
Date: Fri, 18 Oct 2024 15:47:33 +0000
Message-ID: <349564.patch.50c9e0ee1702@nixpkgs.nixlore.dev>
In-Reply-To: <349564@nixpkgs.nixlore.dev>
References: <349564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349564/commits/50c9e0ee1702b1d4a127fc05120bc6d088536f06
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/amaranth-soc/default.nix    | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth-soc/default.nix b/pkgs/development/python-modules/amaranth-soc/default.nix
index 597a1829161f..a33128a376d1 100644
--- a/pkgs/development/python-modules/amaranth-soc/default.nix
+++ b/pkgs/development/python-modules/amaranth-soc/default.nix
@@ -9,22 +9,24 @@
 
 buildPythonPackage rec {
   pname = "amaranth-soc";
-  version = "0.1a-unstable-2024-06-10";
+  version = "0.1a-unstable-2024-10-12";
   pyproject = true;
   # from `pdm show`
-  realVersion = let
-     tag = builtins.elemAt (lib.splitString "-" version) 0;
-     rev = lib.substring 0 7 src.rev;
-    in "${tag}1.dev1+g${rev}";
+  realVersion =
+    let
+      tag = builtins.elemAt (lib.splitString "-" version) 0;
+      rev = lib.substring 0 7 src.rev;
+    in
+    "${tag}1.dev1+g${rev}";
 
   src = fetchFromGitHub {
     owner = "amaranth-lang";
     repo = "amaranth-soc";
-    rev = "e1b842800533f44924f21c3867bc2290084d100f";
-    hash = "sha256-GAGQEncONY566v8hLjGeZ7CRlOt36vHg+0a5xcB+g1Y=";
+    rev = "5c43cf58f15d9cd9c69ff83c97997708d386b2dc";
+    hash = "sha256-o9xjH/nmV7ovw6bQ6PaFGLcjz5gDGb+eQ9eGNRPnBV8=";
   };
 
-  nativeBuildInputs = [ pdm-backend ];
+  build-system = [ pdm-backend ];
   dependencies = [ amaranth ];
 
   preBuild = ''
