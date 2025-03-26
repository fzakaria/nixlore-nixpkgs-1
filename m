From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.pytinyrenderer: init at 0.0.14
Date: Wed, 26 Mar 2025 13:44:33 +0000
Message-ID: <393394.patch.4d62c8546862@nixpkgs.nixlore.dev>
In-Reply-To: <393394@nixpkgs.nixlore.dev>
References: <393394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393394/commits/4d62c8546862064d30282eab7423456fbe08d97f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 .../python-modules/pytinyrenderer/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytinyrenderer/default.nix

diff --git a/pkgs/development/python-modules/pytinyrenderer/default.nix b/pkgs/development/python-modules/pytinyrenderer/default.nix
new file mode 100644
index 000000000000..c2dc075095de
--- /dev/null
+++ b/pkgs/development/python-modules/pytinyrenderer/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pytinyrenderer";
+  version = "0.0.14";
+  pyproject = true;
+
+  # github has no tags
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-X+20eYUJy5EaA6O8no3o1NWqNrHeUuuHjv7xBLlaPRU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "pytinyrenderer"
+  ];
+
+  # There are no tests in the pypi archive
+  doCheck = false;
+
+  meta = {
+    description = "Python bindings for Tiny Renderer";
+    homepage = "https://pypi.org/project/pytinyrenderer/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9abac7174fad..01db0f0e07f1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14898,6 +14898,8 @@ self: super: with self; {
 
   pytimeparse2 = callPackage ../development/python-modules/pytimeparse2 { };
 
+  pytinyrenderer = callPackage ../development/python-modules/pytinyrenderer { };
+
   pytlv = callPackage ../development/python-modules/pytlv { };
 
   pytm = callPackage ../development/python-modules/pytm { };
