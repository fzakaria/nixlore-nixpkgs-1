From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] skjold: 0.6.1 -> 0.6.2
Date: Wed, 22 May 2024 12:06:21 +0000
Message-ID: <313662.patch.c33d2738f6bf@nixpkgs.nixlore.dev>
In-Reply-To: <313662@nixpkgs.nixlore.dev>
References: <313662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313662/commits/c33d2738f6bf97a32316966301c7b45b0c5b45f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/twu/skjold/compare/refs/tags/v0.6.1...v0.6.2

Changelog: https://github.com/twu/skjold/releases/tag/v0.6.2
---
 pkgs/development/tools/skjold/default.nix | 43 +++++++++--------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/tools/skjold/default.nix b/pkgs/development/tools/skjold/default.nix
index e827e727a957..fdf640a22db9 100644
--- a/pkgs/development/tools/skjold/default.nix
+++ b/pkgs/development/tools/skjold/default.nix
@@ -3,47 +3,38 @@
 , python3
 }:
 
-let
-  py = python3.override {
-    packageOverrides = self: super: {
-      packaging = super.packaging.overridePythonAttrs (oldAttrs: rec {
-        version = "21.3";
-        src = oldAttrs.src.override {
-          inherit version;
-          hash = "sha256-3UfEKSfYmrkR5gZRiQfMLTofOLvQJjhZcGQ/nFuOz+s=";
-        };
-        nativeBuildInputs = with python3.pkgs; [ setuptools ];
-        propagatedBuildInputs = with python3.pkgs; [ pyparsing six ];
-      });
-    };
-  };
-in
-with py.pkgs;
-
-buildPythonApplication rec {
+python3.pkgs.buildPythonApplication rec {
   pname = "skjold";
-  version = "0.6.1";
-  format = "pyproject";
+  version = "0.6.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "twu";
-    repo = pname;
+    repo = "skjold";
     rev = "refs/tags/v${version}";
-    hash = "sha256-rsdstzNZvokYfTjEyPrWR+0SJpf9wL0HAesq8+A+tPY=";
+    hash = "sha256-/ltaRs2WZXbrG3cVez+QIwupJrsV550TjOALbHX9Z0I=";
   };
 
-  nativeBuildInputs = with py.pkgs; [
+  pythonRelaxDeps = [
+    "packaging"
+  ];
+
+  build-system = with python3.pkgs; [
     poetry-core
   ];
 
-  propagatedBuildInputs = with py.pkgs; [
+  nativeBuildInputs = with python3.pkgs; [
+    pythonRelaxDepsHook
+  ];
+
+  dependencies = with python3.pkgs; [
     click
     packaging
     pyyaml
     toml
   ];
 
-  nativeCheckInputs = with py.pkgs; [
+  nativeCheckInputs = with python3.pkgs; [
     pytest-mock
     pytest-watch
     pytestCheckHook
@@ -75,7 +66,7 @@ buildPythonApplication rec {
     description = "Tool to Python dependencies against security advisory databases";
     homepage = "https://github.com/twu/skjold";
     changelog = "https://github.com/twu/skjold/releases/tag/v${version}";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
