From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensorflow-metadata: 1.17.1 -> 1.17.2
Date: Tue, 24 Jun 2025 18:15:15 +0000
Message-ID: <419643.patch.31cdd1663e30@nixpkgs.nixlore.dev>
In-Reply-To: <419643@nixpkgs.nixlore.dev>
References: <419643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419643/commits/31cdd1663e30a33b8807eca2f0cc93479d6b7d8e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tensorflow/metadata/compare/refs/tags/v1.17.1...refs/tags/v1.17.2

Changelog: https://github.com/tensorflow/metadata/releases/tag/v1.17.2
---
 .../python-modules/tensorflow-metadata/default.nix        | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-metadata/default.nix b/pkgs/development/python-modules/tensorflow-metadata/default.nix
index d18f450d4d42..8a1352b704d8 100644
--- a/pkgs/development/python-modules/tensorflow-metadata/default.nix
+++ b/pkgs/development/python-modules/tensorflow-metadata/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "tensorflow-metadata";
-  version = "1.17.1";
+  version = "1.17.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tensorflow";
     repo = "metadata";
     tag = "v${version}";
-    hash = "sha256-/jVAGt3nKPwVk+poXzQ9tVCi9HEZENrbjeN4dcOfWeo=";
+    hash = "sha256-YqFQOm8K4WFUlpWqkZm8pZpfupf7ZtJTODJodjLnzK4=";
   };
 
   patches = [ ./build.patch ];
@@ -36,10 +36,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "protobuf"
-  ];
-
   dependencies = [
     absl-py
     googleapis-common-protos
