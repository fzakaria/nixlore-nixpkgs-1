From: "Johannes Fleck" <jfleck@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.wquantiles: init at 0.6
Date: Wed, 07 May 2025 19:22:40 +0000
Message-ID: <405028.patch.87f3a393e14c@nixpkgs.nixlore.dev>
In-Reply-To: <405028@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028/commits/87f3a393e14c2938ba0429c24e2f1230cd44133a
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/wquantiles/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/wquantiles/default.nix

diff --git a/pkgs/development/python-modules/wquantiles/default.nix b/pkgs/development/python-modules/wquantiles/default.nix
new file mode 100644
index 000000000000..e81e77fa999d
--- /dev/null
+++ b/pkgs/development/python-modules/wquantiles/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  numpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "wquantiles";
+  version = "0.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nudomarinero";
+    repo = "wquantiles";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bvDNm7VXDy2kkpiy6WJ+8j1r/JjDNCZ1MX6zRzj/cS8=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ numpy ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "weighted"
+    "wquantiles"
+  ];
+
+  meta = {
+    description = "Weighted quantiles, including weighted median, based on numpy";
+    homepage = "https://github.com/nudomarinero/wquantiles";
+    changelog = "https://github.com/nudomarinero/wquantiles/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bohreromir ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4812e6522c41..91d5385cf3e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -23143,6 +23143,8 @@ self: super: with self; {
 
   world-bank-data = callPackage ../development/python-modules/world-bank-data { };
 
+  wquantiles = callPackage ../development/python-modules/wquantiles { };
+
   wrapcco = callPackage ../development/python-modules/wrapcco { };
 
   wrapio = callPackage ../development/python-modules/wrapio { };
