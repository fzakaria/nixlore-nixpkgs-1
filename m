From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/39] python312Packages.yowsup: modernize
Date: Sat, 24 Aug 2024 00:37:46 +0000
Message-ID: <336899.patch.17ee29bd65f6@nixpkgs.nixlore.dev>
In-Reply-To: <336899@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899/commits/17ee29bd65f66b1c4cf4005094910d8f6b16da88
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yowsup/default.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/yowsup/default.nix b/pkgs/development/python-modules/yowsup/default.nix
index b95a996f7683..06612b963230 100644
--- a/pkgs/development/python-modules/yowsup/default.nix
+++ b/pkgs/development/python-modules/yowsup/default.nix
@@ -4,6 +4,7 @@
   pythonOlder,
   isPy3k,
   fetchFromGitHub,
+  setuptools,
   appdirs,
   consonance,
   protobuf,
@@ -16,7 +17,7 @@
 buildPythonPackage rec {
   pname = "yowsup";
   version = "3.3.0";
-  format = "setuptools";
+  pyproject = true;
 
   # The Python 2.x support of this package is incompatible with `six==1.11`:
   # https://github.com/tgalal/yowsup/issues/2416#issuecomment-365113486
@@ -29,15 +30,14 @@ buildPythonPackage rec {
     sha256 = "1pz0r1gif15lhzdsam8gg3jm6zsskiv2yiwlhaif5rl7lv3p0v7q";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "argparse" "" \
-      --replace "==" ">=" \
-  '';
+  pythonRelaxDeps = true;
+  pythonRemoveDeps = [ "argparse" ];
+
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     appdirs
     consonance
     protobuf
