From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.patool: switch to pypa builder
Date: Wed, 25 Sep 2024 17:33:05 +0000
Message-ID: <344483.patch.5b2af9d2b5fd@nixpkgs.nixlore.dev>
In-Reply-To: <344483@nixpkgs.nixlore.dev>
References: <344483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344483/commits/5b2af9d2b5fdea56b831a4eca10fc296dfe6f64f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/patool/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
index 118d2922c46a..e0a3869b0a44 100644
--- a/pkgs/development/python-modules/patool/default.nix
+++ b/pkgs/development/python-modules/patool/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   p7zip,
   cabextract,
@@ -39,7 +40,7 @@ in
 buildPythonPackage rec {
   pname = "patool";
   version = "3.0.0";
-  format = "setuptools";
+  pyproject = true;
 
   #pypi doesn't have test data
   src = fetchFromGitHub {
@@ -54,6 +55,8 @@ buildPythonPackage rec {
       --replace "path = None" 'path = os.environ["PATH"] + ":${lib.makeBinPath compression-utilities}"'
   '';
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ] ++ compression-utilities;
 
   disabledTests = [
