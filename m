From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.aiocron: fix build
Date: Fri, 18 Apr 2025 16:31:22 +0000
Message-ID: <399788.patch.5314ba3d164a@nixpkgs.nixlore.dev>
In-Reply-To: <399788@nixpkgs.nixlore.dev>
References: <399788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399788/commits/5314ba3d164abcc5a3a9f47c71564222dc5dad77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiocron/default.nix           | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiocron/default.nix b/pkgs/development/python-modules/aiocron/default.nix
index df4351bca325..9c504aaa6618 100644
--- a/pkgs/development/python-modules/aiocron/default.nix
+++ b/pkgs/development/python-modules/aiocron/default.nix
@@ -4,10 +4,12 @@
   fetchPypi,
   setuptools,
   python,
-  croniter,
+  cronsim,
+  python-dateutil,
   tzlocal,
   pytestCheckHook,
   pytest-cov-stub,
+  pytest-xdist,
 }:
 
 buildPythonPackage rec {
@@ -20,23 +22,21 @@ buildPythonPackage rec {
     hash = "sha256-G7ZaNq7hN+iDNZJ4OVbgx9xHi8PpJz/ChB1dDGBF5NI=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    croniter
+  dependencies = [
+    cronsim
+    python-dateutil
     tzlocal
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-cov-stub
+    pytest-xdist
     tzlocal
   ];
 
-  postPatch = ''
-    sed -i "/--ignore/d" setup.cfg
-  '';
-
   postInstall = ''
     rm -rf $out/${python.sitePackages}/tests
   '';
