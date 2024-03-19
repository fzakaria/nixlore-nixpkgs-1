From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/67] Avoid top-level `with ...;` in pkgs/development/julia-modules/extra-python-packages.nix
Date: Tue, 19 Mar 2024 23:07:34 +0000
Message-ID: <297289.patch.6c003aed5526@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/6c003aed55266dc81d7db2dab23c5ce9fa83d19e
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../julia-modules/extra-python-packages.nix          | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/julia-modules/extra-python-packages.nix b/pkgs/development/julia-modules/extra-python-packages.nix
index 30e5179b3820..daceb3fd46d3 100644
--- a/pkgs/development/julia-modules/extra-python-packages.nix
+++ b/pkgs/development/julia-modules/extra-python-packages.nix
@@ -4,9 +4,14 @@
 
 # This file contains an extra mapping from Julia packages to the Python packages they depend on.
 
-with lib;
+let
+  inherit (lib)
+    concatMap
+    filter
+    getAttr
+    hasAttr
+    ;
 
-rec {
   packageMapping = {
     ExcelFiles = ["xlrd"];
     PyPlot = ["matplotlib"];
@@ -19,4 +24,7 @@ rec {
   in
     filter (x: hasAttr x python3.pkgs) allCandidates
   ) names;
+in
+{
+  inherit packageMapping getExtraPythonPackages;
 }
