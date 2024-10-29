From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyphen: 0.16.0 -> 0.17.0
Date: Tue, 29 Oct 2024 17:50:21 +0000
Message-ID: <352152.patch.7652fcf8b9e8@nixpkgs.nixlore.dev>
In-Reply-To: <352152@nixpkgs.nixlore.dev>
References: <352152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352152/commits/7652fcf8b9e80327b5f13680e55526ad0527f0d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyphen/default.nix            | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/pyphen/default.nix b/pkgs/development/python-modules/pyphen/default.nix
index b8464e1852bb..4cc14534185b 100644
--- a/pkgs/development/python-modules/pyphen/default.nix
+++ b/pkgs/development/python-modules/pyphen/default.nix
@@ -2,28 +2,24 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  flit,
+  flit-core,
   pytestCheckHook,
   pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "pyphen";
-  version = "0.16.0";
-  format = "pyproject";
+  version = "0.17.0";
+  pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LABrPd8HLJVxq5dgbZqzwmqS6s7UwNWf0dJpiPMI9BM=";
+    hash = "sha256-HROs0c43o4TXYSlUrmx4AbtMUxbaDiuTeyEnunAqPaQ=";
   };
 
-  nativeBuildInputs = [ flit ];
-
-  preCheck = ''
-    sed -i '/addopts/d' pyproject.toml
-  '';
+  build-system = [ flit-core ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
