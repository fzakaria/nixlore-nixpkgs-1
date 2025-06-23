From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python312Packages.pybind11: build interpreter tests using Catch2
Date: Mon, 23 Jun 2025 10:45:05 +0000
Message-ID: <419220.patch.6a5e8bf7c98a@nixpkgs.nixlore.dev>
In-Reply-To: <419220@nixpkgs.nixlore.dev>
References: <419220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419220/commits/6a5e8bf7c98a27e1d61ff3038ee76316d3a8e309
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pybind11/default.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
index 5c8d9cfde2be..fc79b7730721 100644
--- a/pkgs/development/python-modules/pybind11/default.nix
+++ b/pkgs/development/python-modules/pybind11/default.nix
@@ -10,7 +10,7 @@
   boost,
   eigen,
   python,
-  catch,
+  catch2,
   numpy,
   pytestCheckHook,
   libxcrypt,
@@ -45,7 +45,15 @@ buildPythonPackage rec {
     setuptools
   ];
 
-  buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
+  buildInputs =
+    [
+      # Used only for building tests - something we do even when cross
+      # compiling.
+      catch2
+    ]
+    ++ lib.optionals (pythonOlder "3.9") [
+      libxcrypt
+    ];
   propagatedNativeBuildInputs = [ setupHook ];
 
   dontUseCmakeBuildDir = true;
@@ -71,7 +79,6 @@ buildPythonPackage rec {
   '';
 
   nativeCheckInputs = [
-    catch
     numpy
     pytestCheckHook
   ];
