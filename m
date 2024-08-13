From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/55] julia.withPackages: remove 'with lib;'
Date: Tue, 13 Aug 2024 20:27:15 +0000
Message-ID: <334470.patch.72c0ec7c1917@nixpkgs.nixlore.dev>
In-Reply-To: <334470@nixpkgs.nixlore.dev>
References: <334470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334470/commits/72c0ec7c1917c6cddb38655a7fcbc2a4e7d99bf8
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/julia-modules/extra-python-packages.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/julia-modules/extra-python-packages.nix b/pkgs/development/julia-modules/extra-python-packages.nix
index 30e5179b3820..14731fb9de35 100644
--- a/pkgs/development/julia-modules/extra-python-packages.nix
+++ b/pkgs/development/julia-modules/extra-python-packages.nix
@@ -3,9 +3,6 @@
 }:
 
 # This file contains an extra mapping from Julia packages to the Python packages they depend on.
-
-with lib;
-
 rec {
   packageMapping = {
     ExcelFiles = ["xlrd"];
@@ -14,9 +11,9 @@ rec {
     SymPy = ["sympy"];
   };
 
-  getExtraPythonPackages = names: concatMap (name: let
-    allCandidates = if hasAttr name packageMapping then getAttr name packageMapping else [];
+  getExtraPythonPackages = names: lib.concatMap (name: let
+    allCandidates = if lib.hasAttr name packageMapping then lib.getAttr name packageMapping else [];
   in
-    filter (x: hasAttr x python3.pkgs) allCandidates
+    lib.filter (x: lib.hasAttr x python3.pkgs) allCandidates
   ) names;
 }
