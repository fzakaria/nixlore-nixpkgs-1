From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.codepy: 2019.1 -> 2025.1
Date: Wed, 30 Apr 2025 15:39:41 +0000
Message-ID: <403091.patch.8bef766ef7ce@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091/commits/8bef766ef7ce908f8565f136cff12af7b8400fee
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/codepy/default.nix         | 52 +++++++++++++------
 1 file changed, 36 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/codepy/default.nix b/pkgs/development/python-modules/codepy/default.nix
index edcda2857bc3..1dd2ae2dc370 100644
--- a/pkgs/development/python-modules/codepy/default.nix
+++ b/pkgs/development/python-modules/codepy/default.nix
@@ -2,40 +2,60 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytools,
-  appdirs,
-  six,
+  hatchling,
   cgen,
+  numpy,
+  pytools,
+  platformdirs,
+  typing-extensions,
+  boost,
+  ruff,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "codepy";
-  version = "2019.1";
-  format = "setuptools";
+  version = "2025.1";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "inducer";
     repo = pname;
-    rev = "v${version}";
-    hash = "sha256-viMfB/nDrvDA/IGRZEX+yXylxbbmqbh/fgdYXBzK0zM=";
+    tag = "v${version}";
+    hash = "sha256-PHIC3q9jQlRRoUoemVtyrl5hcZXMX28gRkI5Xpk9yBY=";
   };
 
-  buildInputs = [
-    pytools
-    six
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
     cgen
+    numpy
+    pytools
+    platformdirs
+    typing-extensions
+    # boost is needed for generating boostPython code
+    boost
   ];
-  propagatedBuildInputs = [ appdirs ];
 
   pythonImportsCheck = [ "codepy" ];
 
-  # Tests are broken
-  doCheck = false;
+  nativeCheckInputs = [
+    ruff
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/inducer/codepy";
     description = "Generate and execute native code at run time, from Python";
-    license = licenses.mit;
-    maintainers = with maintainers; [ atila ];
+    changelog = "https://github.com/inducer/codepy/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    # Dynamic compilation and linking are so far only supported in Linux with the GNU toolchain.
+    # See https://github.com/inducer/codepy/blob/c23f44dd3986f7d3d116df88dc5097404f639256/README.rst?plain=1#L14.
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ atila ];
   };
 }
