From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.libcst: 1.7.0 -> 1.8.0
Date: Wed, 28 May 2025 16:50:20 +0000
Message-ID: <411796.patch.01ba69e4f587@nixpkgs.nixlore.dev>
In-Reply-To: <411796@nixpkgs.nixlore.dev>
References: <411796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411796/commits/01ba69e4f58774374d92dd786bfc498f74d8dc59
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Instagram/LibCST/compare/refs/tags/v1.7.0...refs/tags/v1.8.0

Changelog: https://github.com/Instagram/LibCST/blob/v1.8.0/CHANGELOG.md
---
 pkgs/development/python-modules/libcst/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/libcst/default.nix b/pkgs/development/python-modules/libcst/default.nix
index 7504624bf31e..5740deda9663 100644
--- a/pkgs/development/python-modules/libcst/default.nix
+++ b/pkgs/development/python-modules/libcst/default.nix
@@ -10,7 +10,9 @@
   libiconv,
   pytestCheckHook,
   python,
+  pythonOlder,
   pyyaml,
+  pyyaml-ft,
   rustPlatform,
   rustc,
   setuptools-rust,
@@ -20,20 +22,20 @@
 
 buildPythonPackage rec {
   pname = "libcst";
-  version = "1.7.0";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Instagram";
     repo = "LibCST";
     tag = "v${version}";
-    hash = "sha256-KqiB1LieRJJ34kJgIlqyMKCzO7iDen8j9+s0ZmrHe+c=";
+    hash = "sha256-mHYcbw3BfvntKHadObYow8H/2f0LqpfSTbKju0CKhx4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     sourceRoot = "${src.name}/${cargoRoot}";
-    hash = "sha256-EPS506x8KUFAbZ47ZWtH1q0ndXutM2fOqcsYpXRc0+c=";
+    hash = "sha256-K8hug7JeLPIvrqgVaONKfixu8XRvn+pnqS0fHV+nTqg=";
   };
 
   cargoRoot = "native";
@@ -52,7 +54,7 @@ buildPythonPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   dependencies = [
-    pyyaml
+    (if pythonOlder "3.13" then pyyaml else pyyaml-ft)
   ];
 
   nativeCheckInputs = [
