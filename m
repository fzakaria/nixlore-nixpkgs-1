From: "Siddhartha Sahu" <dev@sdht.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.kuzu: init at 0.9.0
Date: Tue, 04 Mar 2025 00:21:04 +0000
Message-ID: <386879.patch.87620ad58a64@nixpkgs.nixlore.dev>
In-Reply-To: <386879@nixpkgs.nixlore.dev>
References: <386879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386879/commits/87620ad58a642ddbf6abb406af5752c1b585acaa
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kuzu/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/kuzu/default.nix

diff --git a/pkgs/development/python-modules/kuzu/default.nix b/pkgs/development/python-modules/kuzu/default.nix
new file mode 100644
index 000000000000..90b62a367ec3
--- /dev/null
+++ b/pkgs/development/python-modules/kuzu/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools-scm,
+  cmake,
+}:
+
+buildPythonPackage rec {
+  pname = "kuzu";
+  version = "0.9.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Llnz1NH8OF6ekNeuCfBy7C9M/v9QhYJSOgA0zrB29us=";
+  };
+
+  pyproject = true;
+
+  nativeBuildInputs = [
+    setuptools-scm
+    cmake
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  pythonImportsCheck = [ "kuzu" ];
+
+  meta = {
+    description = "Python bindings for Kuzu, an embeddable property graph database management system";
+    homepage = "https://kuzudb.com/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sdht0 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7488d38f898d..5738c060e1a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7398,6 +7398,8 @@ self: super: with self; {
 
   kurbopy = callPackage ../development/python-modules/kurbopy { };
 
+  kuzu = callPackage ../development/python-modules/kuzu { };
+
   l18n = callPackage ../development/python-modules/l18n { };
 
   labelbox = callPackage ../development/python-modules/labelbox { };
