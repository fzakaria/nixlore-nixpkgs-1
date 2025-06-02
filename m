From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/99] python313Packages.clldutils: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:36 +0000
Message-ID: <413119.patch.4972b9dab7aa@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/4972b9dab7aa02fab5fd530fa01dd079c8760f45
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clldutils/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/clldutils/default.nix b/pkgs/development/python-modules/clldutils/default.nix
index 71f270396258..70800b121f5b 100644
--- a/pkgs/development/python-modules/clldutils/default.nix
+++ b/pkgs/development/python-modules/clldutils/default.nix
@@ -11,6 +11,7 @@
   mock,
   postgresql,
   pylatexenc,
+  pytest-cov-stub,
   pytest-mock,
   pytestCheckHook,
   python-dateutil,
@@ -32,11 +33,6 @@ buildPythonPackage rec {
     hash = "sha256-OD+WJ9JuYZb/oXDgVqL4i5YlcVEt0+swq0SB3cutyRo=";
   };
 
-  patchPhase = ''
-    substituteInPlace setup.cfg \
-      --replace-fail "--cov" ""
-  '';
-
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [
@@ -53,6 +49,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mock
     postgresql
+    pytest-cov-stub
     pytest-mock
     pytestCheckHook
     git
