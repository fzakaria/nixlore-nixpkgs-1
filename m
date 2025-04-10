From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python313Packages.whoosh-reloaded: init at 2.7.5
Date: Thu, 10 Apr 2025 23:21:57 +0000
Message-ID: <397828.patch.4214cdd7ab47@nixpkgs.nixlore.dev>
In-Reply-To: <397828@nixpkgs.nixlore.dev>
References: <397828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397828/commits/4214cdd7ab47e6edb6860fb5e182cf401d296ddf
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../whoosh-reloaded/default.nix               | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/whoosh-reloaded/default.nix

diff --git a/pkgs/development/python-modules/whoosh-reloaded/default.nix b/pkgs/development/python-modules/whoosh-reloaded/default.nix
new file mode 100644
index 000000000000..9ab8054446a6
--- /dev/null
+++ b/pkgs/development/python-modules/whoosh-reloaded/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  cached-property,
+  fetchFromGitHub,
+  loguru,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "whoosh-reloaded";
+  version = "2.7.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Sygil-Dev";
+    repo = "whoosh-reloaded";
+    tag = "v${version}";
+    hash = "sha256-frM8tw298Yz3u3rLK4CxWUXL6ymCSwYyYhXP/EdyjtQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cached-property
+    loguru
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "whoosh" ];
+
+  meta = {
+    description = "Fast, featureful full-text indexing and searching library implemented in pure Python";
+    homepage = "https://github.com/Sygil-Dev/whoosh-reloaded";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6c824cc22961..2b5750670737 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18821,6 +18821,8 @@ self: super: with self; {
 
   whoosh = callPackage ../development/python-modules/whoosh { };
 
+  whoosh-reloaded = callPackage ../development/python-modules/whoosh-reloaded { };
+
   widgetsnbextension = callPackage ../development/python-modules/widgetsnbextension { };
 
   widlparser = callPackage ../development/python-modules/widlparser { };
