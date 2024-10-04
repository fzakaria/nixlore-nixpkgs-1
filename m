From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] rockcraft: 1.2.3 -> 1.5.3
Date: Fri, 04 Oct 2024 10:33:09 +0000
Message-ID: <346400.patch.3e5165145c95@nixpkgs.nixlore.dev>
In-Reply-To: <346400@nixpkgs.nixlore.dev>
References: <346400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346400/commits/3e5165145c95a7852165311fcb6067bf66e57d22
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rockcraft/package.nix | 57 +++++----------------------
 1 file changed, 10 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/ro/rockcraft/package.nix b/pkgs/by-name/ro/rockcraft/package.nix
index 7b581363ee68..5d54a81b5f2d 100644
--- a/pkgs/by-name/ro/rockcraft/package.nix
+++ b/pkgs/by-name/ro/rockcraft/package.nix
@@ -1,59 +1,20 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   dpkg,
   nix-update-script,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      craft-application = super.craft-application.overridePythonAttrs (old: rec {
-        version = "1.2.1";
-        src = fetchFromGitHub {
-          owner = "canonical";
-          repo = "craft-application";
-          rev = "refs/tags/${version}";
-          hash = "sha256-CXZEWVoE66dlQJp4G8tinufjyaDJaH1Muxz/qd/81oA=";
-        };
-        postPatch = ''
-          substituteInPlace pyproject.toml \
-            --replace-fail "setuptools==67.7.2" "setuptools"
-        '';
-        preCheck = ''
-          export HOME=$(mktemp -d)
-        '';
-      });
-      pydantic-yaml = super.pydantic-yaml.overridePythonAttrs (old: rec {
-        version = "0.11.2";
-        src = fetchFromGitHub {
-          owner = "NowanIlfideme";
-          repo = "pydantic-yaml";
-          rev = "refs/tags/v${version}";
-          hash = "sha256-AeUyVav0/k4Fz69Qizn4hcJKoi/CDR9eUan/nJhWsDY=";
-        };
-        dependencies = with self; [
-          deprecated
-          importlib-metadata
-          pydantic_1
-          ruamel-yaml
-          types-deprecated
-        ];
-      });
-    };
-  };
-in
-python.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "rockcraft";
-  version = "1.2.3";
+  version = "1.5.3";
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "rockcraft";
-    rev = "refs/tags/${version}";
-    hash = "sha256-Qk7Fi4I/5TCf9llGTsTBQsAxUkeVmAlH6tFNYMsyZ1c=";
+    rev = "1d87e33cf207b3a2f16eb125743ec11546fa0cb1";
+    hash = "sha256-QnW3BMu4Tuvj8PCt5eYJbNMiojXpyJ1uza6hpMxxSOE=";
   };
 
   postPatch = ''
@@ -64,17 +25,19 @@ python.pkgs.buildPythonApplication rec {
       --replace-fail "distutils.util" "setuptools.dist"
   '';
 
-  build-system = with python.pkgs; [ setuptools-scm ];
+  build-system = with python3Packages; [ setuptools-scm ];
 
-  dependencies = with python.pkgs; [
+  dependencies = with python3Packages; [
     craft-application
     craft-archives
+    craft-platforms
     spdx-lookup
   ];
 
   nativeCheckInputs =
-    with python.pkgs;
+    with python3Packages;
     [
+      craft-platforms
       pytest-check
       pytest-mock
       pytest-subprocess
