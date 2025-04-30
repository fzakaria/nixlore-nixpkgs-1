From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.constantdict: init at 2025.1.1
Date: Wed, 30 Apr 2025 15:39:40 +0000
Message-ID: <403091.patch.b54c76bb2a62@nixpkgs.nixlore.dev>
In-Reply-To: <403091@nixpkgs.nixlore.dev>
References: <403091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403091/commits/b54c76bb2a62c2c98db5c92d81c5e474d9dbcce6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/constantdict/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/constantdict/default.nix

diff --git a/pkgs/development/python-modules/constantdict/default.nix b/pkgs/development/python-modules/constantdict/default.nix
new file mode 100644
index 000000000000..5aee295a8709
--- /dev/null
+++ b/pkgs/development/python-modules/constantdict/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "constantdict";
+  version = "2025.1.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "matthiasdiener";
+    repo = "constantdict";
+    tag = "v${version}";
+    hash = "sha256-M3duCafyJk/W3KIqP43ErXr/EfCj6/Sin6eCaaxyI5g=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonImportsCheck = [
+    "constantdict"
+  ];
+
+  # Hash value equals on each Python execution in sandbox environment
+  # https://github.com/matthiasdiener/constantdict/blob/49149a3049e99390fead424be58e9fa89120d781/test/test_pickle.py#L100
+  disabledTests = [
+    "test_pickle_hash"
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    homepage = "https://matthiasdiener.github.io/constantdict";
+    downloadPage = "https://github.com/matthiasdiener/constantdict";
+    description = "Immutable dictionary class for Python, implemented as a thin layer around Python's builtin dict class";
+    changelog = "https://github.com/matthiasdiener/constantdict/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 083dde0537f1..6bfe4b43ae21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2805,6 +2805,8 @@ self: super: with self; {
 
   consonance = callPackage ../development/python-modules/consonance { };
 
+  constantdict = callPackage ../development/python-modules/constantdict { };
+
   constantly = callPackage ../development/python-modules/constantly { };
 
   construct = callPackage ../development/python-modules/construct { };
