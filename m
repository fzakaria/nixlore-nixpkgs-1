From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lox: 0.12.0 -> 0.13.0
Date: Sun, 09 Mar 2025 23:23:39 +0000
Message-ID: <388562.patch.7d7ab852b3d8@nixpkgs.nixlore.dev>
In-Reply-To: <388562@nixpkgs.nixlore.dev>
References: <388562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388562/commits/7d7ab852b3d8c134efb1d639cc878e08a1f38e6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lox/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lox/default.nix b/pkgs/development/python-modules/lox/default.nix
index 5cea402143a5..f127251e8ac1 100644
--- a/pkgs/development/python-modules/lox/default.nix
+++ b/pkgs/development/python-modules/lox/default.nix
@@ -12,22 +12,20 @@
 
 buildPythonPackage rec {
   pname = "lox";
-  version = "0.12.0";
+  version = "0.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BrianPugh";
     repo = "lox";
     tag = "v${version}";
-    hash = "sha256-Iv3ZdfsvFLU6lhlH1n+eQ+KIrXESsnC1S2lVFnKFV08=";
+    hash = "sha256-I/+/wl+H3OLAN26qJVqyqgW72GoTddm59j2Y6fsz8AM=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ pathos ];
 
-  pythonRemoveDeps = [ "sphinx-rtd-theme" ];
-
   # setup.py requires pytest-runner for setuptools, which is wrong
   postPatch = ''
     substituteInPlace setup.py --replace-fail '"pytest-runner",' ""
@@ -53,7 +51,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "Threading and Multiprocessing made easy";
-    changelog = "https://github.com/BrianPugh/lox/releases/tag/v${version}";
+    changelog = "https://github.com/BrianPugh/lox/releases/tag/${src.tag}";
     homepage = "https://github.com/BrianPugh/lox";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.greg ];
