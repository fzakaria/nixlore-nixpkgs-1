From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gensim: relax scipy dep, disable on 3.12
Date: Thu, 31 Oct 2024 20:44:36 +0000
Message-ID: <352711.patch.123c188e6ae9@nixpkgs.nixlore.dev>
In-Reply-To: <352711@nixpkgs.nixlore.dev>
References: <352711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352711/commits/123c188e6ae9bec25ac61837e9c1b9ab5f0ef925
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gensim/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gensim/default.nix b/pkgs/development/python-modules/gensim/default.nix
index e02b71f0ca46..c13babd7e4d9 100644
--- a/pkgs/development/python-modules/gensim/default.nix
+++ b/pkgs/development/python-modules/gensim/default.nix
@@ -19,7 +19,8 @@ buildPythonPackage rec {
   version = "4.3.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  # C code generated with CPython3.12 does not work cython_0.
+  disabled = !(pythonOlder "3.12");
 
   src = fetchPypi {
     inherit pname version;
@@ -44,6 +45,10 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  pythonRelaxDeps = [
+    "scipy"
+  ];
+
   pythonImportsCheck = [ "gensim" ];
 
   # Test setup takes several minutes
