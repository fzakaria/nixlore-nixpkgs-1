From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.astroquery: fix build
Date: Fri, 11 Jul 2025 14:34:46 +0000
Message-ID: <424335.patch.549e1bdb99d7@nixpkgs.nixlore.dev>
In-Reply-To: <424335@nixpkgs.nixlore.dev>
References: <424335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424335/commits/549e1bdb99d771bab7205a3783887938b8596bee
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/astroquery/default.nix            | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/astroquery/default.nix b/pkgs/development/python-modules/astroquery/default.nix
index 3da2ea9c8c22..196c96fa62f6 100644
--- a/pkgs/development/python-modules/astroquery/default.nix
+++ b/pkgs/development/python-modules/astroquery/default.nix
@@ -2,7 +2,9 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
   astropy,
+  boto3,
   requests,
   keyring,
   beautifulsoup4,
@@ -31,6 +33,15 @@ buildPythonPackage rec {
     hash = "sha256-5pNKV+XNfUQca7WoWboVphXffzyVIHCmfxwr4nBMaEk=";
   };
 
+  patches = [
+    # https://github.com/astropy/astroquery/pull/3311
+    (fetchpatch2 {
+      name = "setuptools-package-index.patch";
+      url = "https://github.com/astropy/astroquery/commit/9d43beb4b7bea424d73fff0b602ca90026155519.patch";
+      hash = "sha256-3QdOwP1rlWeScGxHT9ZVPmffE7S1XE0cbtnQ8T4bIYw=";
+    })
+  ];
+
   build-system = [
     astropy-helpers
     setuptools
@@ -53,6 +64,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   checkInputs = [
+    boto3
     matplotlib
     pillow
     pytest
