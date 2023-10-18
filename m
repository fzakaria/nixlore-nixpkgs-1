From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] python3Packages.flask-login: 0.6.2 -> unstable-2023-10-17
Date: Wed, 18 Oct 2023 12:30:02 +0000
Message-ID: <261821.patch.3077815d7184@nixpkgs.nixlore.dev>
In-Reply-To: <261821@nixpkgs.nixlore.dev>
References: <261821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261821/commits/3077815d71847dab8a0b2e15a11f595a40688b25
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/flask-login/default.nix        | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/flask-login/default.nix b/pkgs/development/python-modules/flask-login/default.nix
index c1b8c15bea03..7c44e212ca53 100644
--- a/pkgs/development/python-modules/flask-login/default.nix
+++ b/pkgs/development/python-modules/flask-login/default.nix
@@ -2,7 +2,7 @@
 , asgiref
 , blinker
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , flask
 , pytestCheckHook
 , pythonAtLeast
@@ -13,15 +13,18 @@
 
 buildPythonPackage rec {
   pname = "flask-login";
-  version = "0.6.2";
+  version = "unstable-2023-10-17";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
-  src = fetchPypi {
-    pname = "Flask-Login";
-    inherit version;
-    hash = "sha256-wKe6qf3ESM3T3W8JOd9y7sUXey96vmy4L8k00pyqycM=";
+  src = fetchFromGitHub {
+    owner = "maxcountryman";
+    repo = pname;
+    # no new release since Jul 2022
+    # newer release needed for compatibility with newer flask
+    rev = "2204b4eee7b215977ba5a1bf85e2061f7fa65e20";
+    hash = "sha256-7QVPrD5AF1jb5czOh8FxAE778eyLDVhKIH5Mg77kiR4=";
   };
 
   propagatedBuildInputs = [
