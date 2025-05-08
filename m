From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.coredis: switch to pypa builder
Date: Thu, 08 May 2025 17:20:41 +0000
Message-ID: <405304.patch.5aa2d4383e50@nixpkgs.nixlore.dev>
In-Reply-To: <405304@nixpkgs.nixlore.dev>
References: <405304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405304/commits/5aa2d4383e50dd633fe0fcd1376092bd7e7a3e0a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/coredis/default.nix        | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coredis/default.nix b/pkgs/development/python-modules/coredis/default.nix
index 46a27313612d..5753cb7327d8 100644
--- a/pkgs/development/python-modules/coredis/default.nix
+++ b/pkgs/development/python-modules/coredis/default.nix
@@ -2,21 +2,25 @@
   lib,
   async-timeout,
   buildPythonPackage,
+  setuptools,
+  versioneer,
   deprecated,
   fetchFromGitHub,
+  packaging,
   pympler,
   pytest-asyncio,
   pytest-lazy-fixtures,
   pytestCheckHook,
   pythonOlder,
   redis,
+  typing-extensions,
   wrapt,
 }:
 
 buildPythonPackage rec {
   pname = "coredis";
   version = "4.22.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -28,14 +32,25 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    sed -i '/mypy==/d' pyproject.toml
+    sed -i '/packaging/d' pyproject.toml
+    sed -i '/pympler/d' pyproject.toml
+    sed -i '/types_deprecated/d' pyproject.toml
     substituteInPlace pytest.ini \
       --replace "-K" ""
   '';
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+    versioneer
+  ];
+
+  dependencies = [
     async-timeout
     deprecated
+    packaging
     pympler
+    typing-extensions
     wrapt
   ];
 
