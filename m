From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.hap-python: refactor
Date: Sun, 03 Nov 2024 15:28:20 +0000
Message-ID: <353413.patch.affa833b2aeb@nixpkgs.nixlore.dev>
In-Reply-To: <353413@nixpkgs.nixlore.dev>
References: <353413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353413/commits/affa833b2aebe455a637860da5b3f968c3fcea38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hap-python/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hap-python/default.nix b/pkgs/development/python-modules/hap-python/default.nix
index 4ac98921504e..533a6d040a8b 100644
--- a/pkgs/development/python-modules/hap-python/default.nix
+++ b/pkgs/development/python-modules/hap-python/default.nix
@@ -13,15 +13,16 @@
   pytest-timeout,
   pytestCheckHook,
   pythonOlder,
+  setuptools,
   zeroconf,
 }:
 
 buildPythonPackage rec {
   pname = "hap-python";
   version = "4.9.2";
-  format = "setuptools";
+  pyproject = true;
 
-  disabled = pythonOlder "3.6";
+  disabled = pythonOlder "3.8";
 
   src = fetchFromGitHub {
     owner = "ikalchev";
@@ -30,7 +31,9 @@ buildPythonPackage rec {
     hash = "sha256-mBjVUfNHuGSeLRisqu9ALpTDwpxHir+6X0scq+HrzxA=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     async-timeout
     chacha20poly1305-reuseable
     cryptography
