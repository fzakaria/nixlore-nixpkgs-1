From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/99] python313Packages.pyramid-jinja2: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:03:36 +0000
Message-ID: <413119.patch.726208fdca93@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/726208fdca93396b0349dd9ba6a6320e6baf2970
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyramid-jinja2/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyramid-jinja2/default.nix b/pkgs/development/python-modules/pyramid-jinja2/default.nix
index f15a3623ee23..d18f872c570b 100644
--- a/pkgs/development/python-modules/pyramid-jinja2/default.nix
+++ b/pkgs/development/python-modules/pyramid-jinja2/default.nix
@@ -6,6 +6,7 @@
   markupsafe,
   jinja2,
   pytestCheckHook,
+  pytest-cov-stub,
   zope-deprecation,
   pyramid,
   pythonOlder,
@@ -34,13 +35,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     webtest
     pytestCheckHook
+    pytest-cov-stub
   ];
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace " --cov" ""
-  '';
-
   pythonImportsCheck = [ "pyramid_jinja2" ];
 
   disabledTests = [
