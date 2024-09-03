From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-jquery: fix build with doCheck=false
Date: Tue, 03 Sep 2024 20:50:30 +0000
Message-ID: <339346.patch.b174220283d1@nixpkgs.nixlore.dev>
In-Reply-To: <339346@nixpkgs.nixlore.dev>
References: <339346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339346/commits/b174220283d1011e40b360db043154f9de8d7bda
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for example when cross compiling
---
 .../python-modules/sphinxcontrib-jquery/default.nix          | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix b/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix
index 66047794ecea..afc005af66ef 100644
--- a/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-jquery/default.nix
@@ -39,10 +39,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sphinxcontrib.jquery" ];
 
+  dependencies = [
+    sphinx
+  ];
+
   nativeCheckInputs = [
     defusedxml
     pytestCheckHook
-    sphinx
   ];
 
   pythonNamespaces = [ "sphinxcontrib" ];
