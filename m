From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyvlx: refactor
Date: Mon, 21 Oct 2024 20:33:38 +0000
Message-ID: <350338.patch.026c4e214b62@nixpkgs.nixlore.dev>
In-Reply-To: <350338@nixpkgs.nixlore.dev>
References: <350338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350338/commits/026c4e214b6269857ae258341f4402ce927d6306
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvlx/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyvlx/default.nix b/pkgs/development/python-modules/pyvlx/default.nix
index cb4400b7bcb1..73973a6ad989 100644
--- a/pkgs/development/python-modules/pyvlx/default.nix
+++ b/pkgs/development/python-modules/pyvlx/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   version = "0.2.25";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  disabled = pythonOlder "3.11";
 
   src = fetchFromGitHub {
     owner = "Julius2342";
@@ -25,9 +25,9 @@ buildPythonPackage rec {
     hash = "sha256-c0HlmqLvpIn2GXorOArBKJ0YzvWz1spmhWwm6Gow2iU=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     pyyaml
     typing-extensions
     zeroconf
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/Julius2342/pyvlx";
     changelog = "https://github.com/Julius2342/pyvlx/releases/tag/${version}";
-    license = with licenses; [ lgpl2Only ];
+    license = licenses.lgpl2Only;
     maintainers = with maintainers; [ fab ];
     broken = stdenv.hostPlatform.isDarwin;
   };
