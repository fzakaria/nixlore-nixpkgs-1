From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] python3Packages.flask: 2.2.5 -> 2.3.2
Date: Wed, 18 Oct 2023 12:30:03 +0000
Message-ID: <261821.patch.659af9effdd7@nixpkgs.nixlore.dev>
In-Reply-To: <261821@nixpkgs.nixlore.dev>
References: <261821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261821/commits/659af9effdd7d8e84c4095df326f2532e3153270
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../development/python-modules/flask/default.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index b7914ad3777e..eee943685efa 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -10,6 +10,9 @@
 , werkzeug
 , pytestCheckHook
 , pythonOlder
+, flit-core
+, setuptools
+, blinker
   # used in passthru.tests
 , flask-limiter
 , flask-restful
@@ -19,19 +22,28 @@
 
 buildPythonPackage rec {
   pname = "flask";
-  version = "2.2.5";
+  version = "2.3.2";
+  format = "pyproject";
 
   src = fetchPypi {
     pname = "Flask";
     inherit version;
-    hash = "sha256-7e6bCn/yZiG9WowQ/0hK4oc3okENmbC7mmhQx/uXeqA=";
+    hash = "sha256-jC+avUep6N9/DD8JHOlJfQEdw7Me/89MhabitQ9BFO8=";
   };
 
+  disabled = pythonOlder "3.8";
+
+  nativeBuildInputs = [
+    flit-core
+    setuptools
+  ];
+
   propagatedBuildInputs = [
     click
     itsdangerous
     jinja2
     werkzeug
+    blinker
   ] ++ lib.optional (pythonOlder "3.10") importlib-metadata;
 
   nativeCheckInputs = [
