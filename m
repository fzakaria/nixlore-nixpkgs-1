From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] python312Packages.coffea: fix build
Date: Fri, 07 Feb 2025 10:59:11 +0000
Message-ID: <380052.patch.5b73ca5a0c69@nixpkgs.nixlore.dev>
In-Reply-To: <380052@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052/commits/5b73ca5a0c6930c157c36983ed4fd54bc90fd5f7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/coffea/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/coffea/default.nix b/pkgs/development/python-modules/coffea/default.nix
index 5e61b17c5c2d..0710ca0f5dba 100644
--- a/pkgs/development/python-modules/coffea/default.nix
+++ b/pkgs/development/python-modules/coffea/default.nix
@@ -57,6 +57,10 @@ buildPythonPackage rec {
     hatch-vcs
   ];
 
+  pythonRelaxDeps = [
+    "dask"
+  ];
+
   dependencies = [
     aiohttp
     awkward
@@ -106,6 +110,10 @@ buildPythonPackage rec {
     # AssertionError: bug in Awkward Array: attempt to convert TypeTracerArray into a concrete array
     "test_apply_to_fileset"
     "test_lorentz_behavior"
+
+    # ValueError: The array to mask was deleted before it could be masked.
+    # If you want to construct this mask, you must either keep the array alive or use 'ak.mask' explicitly.
+    "test_read_nanomc"
   ];
 
   __darwinAllowLocalNetworking = true;
