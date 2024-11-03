From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pynvim: 0.5.0 -> 0.5.1
Date: Sun, 03 Nov 2024 09:55:36 +0000
Message-ID: <353309.patch.9fa7866c5657@nixpkgs.nixlore.dev>
In-Reply-To: <353309@nixpkgs.nixlore.dev>
References: <353309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353309/commits/9fa7866c56578f3662f4c5e2444f702697f42bb5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/neovim/pynvim/compare/refs/tags/0.5.0...0.5.1

Changelog: https://github.com/neovim/pynvim/releases/tag/0.5.1
---
 .../python-modules/pynvim/default.nix         | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/pynvim/default.nix b/pkgs/development/python-modules/pynvim/default.nix
index c17df5386938..5a2ff7cd0cd9 100644
--- a/pkgs/development/python-modules/pynvim/default.nix
+++ b/pkgs/development/python-modules/pynvim/default.nix
@@ -4,44 +4,40 @@
   fetchFromGitHub,
   setuptools,
   msgpack,
+  isPyPy,
   greenlet,
   pythonOlder,
-  isPyPy,
+  typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "pynvim";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "neovim";
     repo = "pynvim";
     rev = "refs/tags/${version}";
-    hash = "sha256-3LqgKENFzdfCjMlD6Xzv5W23yvIkNMUYo2+LlzKZ3cc=";
+    hash = "sha256-YVAWu+i2pElq8OhibSqh9ogk+xWDRCZT4niDF/oMnzY=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace " + pytest_runner" ""
-  '';
-
-  buildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ msgpack ] ++ lib.optionals (!isPyPy) [ greenlet ];
+  dependencies =
+    [ msgpack ]
+    ++ lib.optionals (!isPyPy) [ greenlet ] ++ lib.optionals (pythonOlder "3.12") [ typing-extensions ];
 
   # Tests require pkgs.neovim which we cannot add because of circular dependency
   doCheck = false;
 
   pythonImportsCheck = [ "pynvim" ];
 
-  meta = with lib; {
+  meta = {
     description = "Python client for Neovim";
     homepage = "https://github.com/neovim/pynvim";
     changelog = "https://github.com/neovim/pynvim/releases/tag/${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ figsoda ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ figsoda ];
   };
 }
