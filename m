From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymatgen: disable test that crashes on Darwin
Date: Sun, 06 Jul 2025 16:13:14 +0000
Message-ID: <422968.patch.72ba52b6f6a3@nixpkgs.nixlore.dev>
In-Reply-To: <422968@nixpkgs.nixlore.dev>
References: <422968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422968/commits/72ba52b6f6a37ebe29dd7f20f50f9a8e6c63c1af
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymatgen/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index adb87f41b992..3d737f1e0af8 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -152,6 +152,7 @@ buildPythonPackage rec {
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Fatal Python error: Aborted
       # matplotlib/backend_bases.py", line 2654 in create_with_canvas
+      # https://github.com/materialsproject/pymatgen/issues/4452
       "test_angle"
       "test_as_dict_from_dict"
       "test_attributes"
@@ -176,6 +177,10 @@ buildPythonPackage rec {
     # Crash when running the pmg command
     # Critical error: required built-in appearance SystemAppearance not found
     "tests/cli/test_pmg_plot.py"
+
+    # attempt to insert nil object from objects[1]
+    # https://github.com/materialsproject/pymatgen/issues/4452
+    "tests/io/abinit/test_abitimer.py"
   ];
 
   meta = {
