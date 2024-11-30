From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.rdflib: use default pytestCheckHook
Date: Sat, 30 Nov 2024 11:13:12 +0000
Message-ID: <360380.patch.51da93207ee5@nixpkgs.nixlore.dev>
In-Reply-To: <360380@nixpkgs.nixlore.dev>
References: <360380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360380/commits/51da93207ee529c3eff0e719e65edc3b2f705b52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rdflib/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rdflib/default.nix b/pkgs/development/python-modules/rdflib/default.nix
index 4403778f3165..6b52f646a78c 100644
--- a/pkgs/development/python-modules/rdflib/default.nix
+++ b/pkgs/development/python-modules/rdflib/default.nix
@@ -21,7 +21,7 @@
   # tests
   pip,
   pytest-cov-stub,
-  pytest7CheckHook,
+  pytestCheckHook,
   setuptools,
 }:
 
@@ -55,8 +55,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pip
     pytest-cov-stub
-    # Failed: DID NOT WARN. No warnings of type (<class 'UserWarning'>,) were emitted.
-    pytest7CheckHook
+    pytestCheckHook
     setuptools
   ] ++ optional-dependencies.networkx ++ optional-dependencies.html;
 
