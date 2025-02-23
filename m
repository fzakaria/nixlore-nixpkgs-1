From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.faicons: init at 0.2.2
Date: Sun, 23 Feb 2025 04:28:28 +0000
Message-ID: <384436.patch.f2f4f6d37e8b@nixpkgs.nixlore.dev>
In-Reply-To: <384436@nixpkgs.nixlore.dev>
References: <384436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384436/commits/f2f4f6d37e8b1509f24207478f3d227702e4a490
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/faicons/default.nix        | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/faicons/default.nix

diff --git a/pkgs/development/python-modules/faicons/default.nix b/pkgs/development/python-modules/faicons/default.nix
new file mode 100644
index 000000000000..4f3e42ae7dd1
--- /dev/null
+++ b/pkgs/development/python-modules/faicons/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  htmltools,
+  lib,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "faicons";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "posit-dev";
+    repo = "py-faicons";
+    tag = "v${version}";
+    hash = "sha256-okkZ8anirjcZcZeB3XjvNJpiYQEau+o6dmCGqFBD8XY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    htmltools
+  ];
+
+  pythonImportsCheck = [ "faicons" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/posit-dev/py-faicons/blob/${src.tag}/CHANGELOG.md";
+    description = "Interface to Font-Awesome for use in Shiny";
+    homepage = "https://github.com/posit-dev/py-faicons";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 402446041f29..f59f5cdf7746 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4488,6 +4488,8 @@ self: super: with self; {
 
   factory-boy = callPackage ../development/python-modules/factory-boy { };
 
+  faicons = callPackage ../development/python-modules/faicons { };
+
   fairscale = callPackage ../development/python-modules/fairscale { };
 
   fairseq = callPackage ../development/python-modules/fairseq { };
