From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xeddsa: 1.1.0 -> 1.1.1
Date: Fri, 11 Jul 2025 19:05:40 +0000
Message-ID: <424396.patch.bec4860dbcd4@nixpkgs.nixlore.dev>
In-Reply-To: <424396@nixpkgs.nixlore.dev>
References: <424396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424396/commits/bec4860dbcd45a586f8aad8675b5f903e841f25b
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xeddsa/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/xeddsa/default.nix b/pkgs/development/python-modules/xeddsa/default.nix
index fba8c0793e66..ea6e648f3b94 100644
--- a/pkgs/development/python-modules/xeddsa/default.nix
+++ b/pkgs/development/python-modules/xeddsa/default.nix
@@ -7,26 +7,22 @@
   libsodium,
   libxeddsa,
   pytestCheckHook,
+  pytest-cov-stub,
   nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "xeddsa";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Syndace";
     repo = "python-xeddsa";
     tag = "v${version}";
-    hash = "sha256-636zsJXD8EtLDXMIkJTON0g3sg0EPrMzcfR7SUrURac=";
+    hash = "sha256-5s6ERazWnwYEc0d5e+eSdvOCTklBQVrjzvlNifC2zKU=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools<74" "setuptools"
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   build-system = [ setuptools ];
@@ -40,6 +36,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-cov-stub
   ];
 
   pythonImportsCheck = [ "xeddsa" ];
