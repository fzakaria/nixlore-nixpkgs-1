From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.meeko: 0.5.1 -> 0.6.1
Date: Fri, 03 Jan 2025 09:26:01 +0000
Message-ID: <370542.patch.64e3e710d3e5@nixpkgs.nixlore.dev>
In-Reply-To: <370542@nixpkgs.nixlore.dev>
References: <370542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370542/commits/64e3e710d3e59ef786df184f89824ec062b519bd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/forlilab/Meeko/compare/refs/tags/v0.5.1...v0.6.1

Changelog: https://github.com/forlilab/Meeko/releases/tag/v0.6.1
---
 .../python-modules/meeko/default.nix          | 37 +++++++------------
 1 file changed, 14 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/meeko/default.nix b/pkgs/development/python-modules/meeko/default.nix
index f949051d7199..b9bde5ed5dc8 100644
--- a/pkgs/development/python-modules/meeko/default.nix
+++ b/pkgs/development/python-modules/meeko/default.nix
@@ -2,44 +2,35 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch,
+  gemmi,
   numpy,
   pytestCheckHook,
-  pythonOlder,
   rdkit,
   scipy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "meeko";
-  version = "0.5.1";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.5";
+  version = "0.6.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "forlilab";
     repo = "Meeko";
     tag = "v${version}";
-    hash = "sha256-I/kAO0a6DbDqmzjS36ETuoH/Z1gR2eNpyE3herHDKMs=";
+    hash = "sha256-ViIBiczwxTwraYn8UnFAZFCFT28v3WEYm04W2YpU/4g=";
   };
 
-  patches = [
-    # https://github.com/forlilab/Meeko/issues/60
-    (fetchpatch {
-      name = "fix-unknown-sidechains.patch";
-      url = "https://github.com/forlilab/Meeko/commit/28c9fbfe3b778aa1bd5e8d7e4f3e6edf44633a0c.patch";
-      hash = "sha256-EJbLnbKTTOsTxKtLiU7Af07yjfY63ungGUHbGvrm0AU=";
-    })
-    (fetchpatch {
-      name = "add-test-data.patch";
-      url = "https://github.com/forlilab/Meeko/commit/57b52e3afffb82685cdd1ef1bf6820d55924b97a.patch";
-      hash = "sha256-nLnyIjT68iaY3lAEbH9EJ5jZflhxABBwDqw8kaRKf3k=";
-    })
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [
+    "gemmi"
+    "rdkit"
   ];
 
-  propagatedBuildInputs = [
-    # setup.py only requires numpy but others are needed at runtime
+  dependencies = [
+    gemmi
     numpy
     rdkit
     scipy
@@ -52,8 +43,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python package for preparing small molecule for docking";
     homepage = "https://github.com/forlilab/Meeko";
-    changelog = "https://github.com/forlilab/Meeko/releases/tag/v${version}";
-    license = lib.licenses.lgpl21Only;
+    changelog = "https://github.com/forlilab/Meeko/releases/tag/${src.tag}";
+    license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ natsukium ];
   };
 }
