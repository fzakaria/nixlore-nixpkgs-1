From: "Alex" <12470950+alex-nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] gaphor: 2.8.2 -> 2.26.0
Date: Sun, 02 Jun 2024 14:59:43 +0000
Message-ID: <316688.patch.f2fb71f4629b@nixpkgs.nixlore.dev>
In-Reply-To: <316688@nixpkgs.nixlore.dev>
References: <316688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316688/commits/f2fb71f4629bbd82244e21aae1e18fbbab7039c6
X-GitHub-Login: alex-nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/babel/default.nix   | 4 ++--
 pkgs/development/python-modules/pycairo/default.nix | 2 +-
 pkgs/tools/misc/gaphor/default.nix                  | 6 ++++--
 3 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
index de68774a358b..0499c1f52c94 100644
--- a/pkgs/development/python-modules/babel/default.nix
+++ b/pkgs/development/python-modules/babel/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "babel";
-  version = "2.15.0";
+  version = "2.16.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ja8OJl0FdovGx6MUzxMh6aEjr8MozGNcGGIqLzCgRBM=";
+    hash = "sha256-0fNVTKJmBf4XPz3gxl91D1pC+SRJm/E03mQjWCKY4xY=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/pycairo/default.nix b/pkgs/development/python-modules/pycairo/default.nix
index 4f4859e007c3..b08ed923670f 100644
--- a/pkgs/development/python-modules/pycairo/default.nix
+++ b/pkgs/development/python-modules/pycairo/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "pycairo";
-  version = "1.26.0";
+  version = "1.26.1";
 
   disabled = pythonOlder "3.6";
 
diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
index 1607b65156ad..2c1bb2011859 100644
--- a/pkgs/tools/misc/gaphor/default.nix
+++ b/pkgs/tools/misc/gaphor/default.nix
@@ -28,14 +28,16 @@
 
 buildPythonApplication rec {
   pname = "gaphor";
-  version = "2.25.1";
+  version = "2.26.0";
   format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-+qqsSLjdY2I19fxdfkOEQ9DhTTHccUDll4O5yqtLiz0=";
+    hash = "sha256-e0K5bfgPqlJh8qrAz40c/w3ANzkfa/6txuqzQDJYXfE=";
   };
 
+  pythonRelaxDeps = [ "defusedxml" ];
+
   nativeBuildInputs = [
     copyDesktopItems
     gobject-introspection
