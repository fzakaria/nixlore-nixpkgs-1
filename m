From: "Danil Suetin" <suetin085@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.milc: refactor and add tests
Date: Mon, 20 Jan 2025 22:04:22 +0000
Message-ID: <375387.patch.d23f8d2582c4@nixpkgs.nixlore.dev>
In-Reply-To: <375387@nixpkgs.nixlore.dev>
References: <375387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375387/commits/d23f8d2582c46305d0373ecf90315eb34b46d04a
X-GitHub-Login: dani0854
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/milc/default.nix           | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/milc/default.nix b/pkgs/development/python-modules/milc/default.nix
index fa5f386a7fd6..f6d9e319827f 100644
--- a/pkgs/development/python-modules/milc/default.nix
+++ b/pkgs/development/python-modules/milc/default.nix
@@ -9,23 +9,37 @@
   spinners,
   types-colorama,
   typing-extensions,
-  nose2,
+  setuptools,
+  pytestCheckHook,
   semver,
 }:
 
 buildPythonPackage rec {
   pname = "milc";
   version = "1.9.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "clueboard";
     repo = "milc";
-    rev = version;
+    tag = version;
     hash = "sha256-byj2mcDxLl7rZEFjAt/g1kHllnVxiTIQaTMG24GeSVc=";
   };
 
-  propagatedBuildInputs = [
+  postPatch = ''
+    # Needed for tests
+    patchShebangs --build \
+      example \
+      custom_logger \
+      questions \
+      sparkline \
+      hello \
+      passwd_confirm \
+      passwd_complexity \
+      config_source
+  '';
+
+  dependencies = [
     argcomplete
     colorama
     halo
@@ -35,8 +49,12 @@ buildPythonPackage rec {
     typing-extensions
   ];
 
+  build-system = [
+    setuptools
+  ];
+
   nativeCheckInputs = [
-    nose2
+    pytestCheckHook
     semver
   ];
 
