From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyxel: fix wheel not including python files with maturin 1.7.1+
Date: Thu, 28 Nov 2024 20:10:13 +0000
Message-ID: <359943.patch.22fc2ec53640@nixpkgs.nixlore.dev>
In-Reply-To: <359943@nixpkgs.nixlore.dev>
References: <359943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359943/commits/22fc2ec536406dcf43b6eb5ab42b4562b7817394
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyxel/maturin-path-resolution-workaround.patch | 12 ++++++++++++
 pkgs/by-name/py/pyxel/package.nix                  | 14 +++++++++-----
 2 files changed, 21 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/py/pyxel/maturin-path-resolution-workaround.patch

diff --git a/pkgs/by-name/py/pyxel/maturin-path-resolution-workaround.patch b/pkgs/by-name/py/pyxel/maturin-path-resolution-workaround.patch
new file mode 100644
index 000000000000..7d30052b091b
--- /dev/null
+++ b/pkgs/by-name/py/pyxel/maturin-path-resolution-workaround.patch
@@ -0,0 +1,12 @@
+diff --git a/python/pyproject.toml b/python/pyproject.toml
+index 5751510..774d959 100644
+--- a/python/pyproject.toml
++++ b/python/pyproject.toml
+@@ -35,7 +35,6 @@ pyxel = "pyxel.cli:cli"
+ [tool.maturin]
+ manifest-path = "../rust/pyxel-wrapper/Cargo.toml"
+ module-name = "pyxel.pyxel_wrapper"
+-python-source = "../python"
+ 
+ [tool.maturin.target."x86_64-apple-darwin"]
+ macos-deployment-target = "10.12"
diff --git a/pkgs/by-name/py/pyxel/package.nix b/pkgs/by-name/py/pyxel/package.nix
index b2041d5e7682..ce2edaf33bf5 100644
--- a/pkgs/by-name/py/pyxel/package.nix
+++ b/pkgs/by-name/py/pyxel/package.nix
@@ -1,18 +1,16 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   rustPlatform,
   SDL2,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "pyxel";
   version = "2.1.6";
   pyproject = true;
 
-  disabled = python3.pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "kitao";
     repo = "pyxel";
@@ -20,7 +18,12 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-6S+fl6J1JN785HxG8i0oYlwoTsqa3Gm1DpCd4swUPZ8=";
   };
 
-  patches = [ ./never-bundle-sdl2.patch ];
+  patches = [
+    ./never-bundle-sdl2.patch
+
+    # See https://github.com/PyO3/maturin/issues/2290 and https://github.com/kitao/pyxel/pull/583
+    ./maturin-path-resolution-workaround.patch
+  ];
 
   postPatch = ''
     cp ${./Cargo.lock} rust/Cargo.lock
@@ -51,6 +54,7 @@ python3.pkgs.buildPythonApplication rec {
   pythonImportsCheck = [
     "pyxel"
     "pyxel.pyxel_wrapper"
+    "pyxel.cli"
   ];
 
   meta = {
