From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/25] python313Packages.cherrypy: migrate to pytest-cov-stub
Date: Fri, 21 Feb 2025 18:22:34 +0000
Message-ID: <384002.patch.63547d821fae@nixpkgs.nixlore.dev>
In-Reply-To: <384002@nixpkgs.nixlore.dev>
References: <384002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384002/commits/63547d821fae7ea23fd17e496fa2720fc2d9f535
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cherrypy/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cherrypy/default.nix b/pkgs/development/python-modules/cherrypy/default.nix
index 7f3bd134f29f..fbef13be43ad 100644
--- a/pkgs/development/python-modules/cherrypy/default.nix
+++ b/pkgs/development/python-modules/cherrypy/default.nix
@@ -10,6 +10,7 @@
   path,
   portend,
   pyopenssl,
+  pytest-cov-stub,
   pytest-forked,
   pytest-services,
   pytestCheckHook,
@@ -38,10 +39,7 @@ buildPythonPackage rec {
   postPatch = ''
     # Disable doctest plugin because times out
     substituteInPlace pytest.ini \
-      --replace-fail "--doctest-modules" "-vvv" \
-      --replace-fail "-p pytest_cov" "" \
-      --replace-fail "--no-cov-on-fail" ""
-    sed -i "/--cov/d" pytest.ini
+      --replace-fail "--doctest-modules" "-vvv"
   '';
 
   build-system = [ setuptools-scm ];
@@ -57,6 +55,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     objgraph
     path
+    pytest-cov-stub
     pytest-forked
     pytest-services
     pytestCheckHook
