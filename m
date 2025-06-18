From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.object-ql: init at 0.1.3
Date: Wed, 18 Jun 2025 11:18:25 +0000
Message-ID: <417806.patch.a416db96821c@nixpkgs.nixlore.dev>
In-Reply-To: <417806@nixpkgs.nixlore.dev>
References: <417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417806/commits/a416db96821cd0c36a10323f1959ee5019ff9e40
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/object-ql/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/object-ql/default.nix

diff --git a/pkgs/development/python-modules/object-ql/default.nix b/pkgs/development/python-modules/object-ql/default.nix
new file mode 100644
index 000000000000..693ffbc662d0
--- /dev/null
+++ b/pkgs/development/python-modules/object-ql/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+
+  gramps,
+  pyparsing,
+
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage {
+  pname = "object-ql";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dsblank";
+    repo = "object-ql";
+    rev = "81809e980faed7e8a5b5ba661b6b271d18408747"; # releases were not tagged
+    hash = "sha256-N1RucnR/QQvFf+RzSv45T5neU8QR2UN+nftZAy5LUkg=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    gramps
+    pyparsing
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "object_ql"
+  ];
+
+  meta = {
+    description = "Object query language for dictionary-like data";
+    homepage = "https://github.com/dsblank/object-ql";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 235e6b9221ab..4500424ff494 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10585,6 +10585,8 @@ self: super: with self; {
 
   objax = callPackage ../development/python-modules/objax { };
 
+  object-ql = callPackage ../development/python-modules/object-ql { };
+
   objexplore = callPackage ../development/python-modules/objexplore { };
 
   objgraph = callPackage ../development/python-modules/objgraph {
