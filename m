From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.meds: init at 0.4.1
Date: Mon, 28 Apr 2025 19:48:38 +0000
Message-ID: <402605.patch.857b66f40c82@nixpkgs.nixlore.dev>
In-Reply-To: <402605@nixpkgs.nixlore.dev>
References: <402605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402605/commits/857b66f40c82d437a548c0de371f98c1223a7360
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meds/default.nix           | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/meds/default.nix

diff --git a/pkgs/development/python-modules/meds/default.nix b/pkgs/development/python-modules/meds/default.nix
new file mode 100644
index 000000000000..078eb538a181
--- /dev/null
+++ b/pkgs/development/python-modules/meds/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  flexible-schema,
+  jsonschema,
+  pyarrow,
+  typing-extensions,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "meds";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Medical-Event-Data-Standard";
+    repo = "meds";
+    tag = version;
+    hash = "sha256-+HgKvtPH4X0YhlOR0YIROYL9hisNja2tGVDa1rc+q8k=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    flexible-schema
+    jsonschema
+    pyarrow
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [
+    "meds"
+  ];
+
+  meta = {
+    description = "Schema definitions and Python types for the Medical Event Data Standard";
+    homepage = "https://github.com/Medical-Event-Data-Standard/meds";
+    changelog = "https://github.com/Medical-Event-Data-Standard/meds/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd5002d9b720..2ce5580300dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9211,6 +9211,8 @@ self: super: with self; {
 
   medpy = callPackage ../development/python-modules/medpy { };
 
+  meds = callPackage ../development/python-modules/meds { };
+
   medvol = callPackage ../development/python-modules/medvol { };
 
   meeko = callPackage ../development/python-modules/meeko { };
