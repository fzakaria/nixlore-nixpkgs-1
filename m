From: "Petr Hodina" <phodina@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pybind-11-mkdoc: init at 0-unstable-2023-02-08
Date: Sat, 26 Apr 2025 13:10:36 +0000
Message-ID: <402019.patch.a59f0a67a356@nixpkgs.nixlore.dev>
In-Reply-To: <402019@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019/commits/a59f0a67a356a99f4daaf8cab0141ef95a970814
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pybind11-mkdoc/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybind11-mkdoc/default.nix

diff --git a/pkgs/development/python-modules/pybind11-mkdoc/default.nix b/pkgs/development/python-modules/pybind11-mkdoc/default.nix
new file mode 100644
index 000000000000..d5fb9092c301
--- /dev/null
+++ b/pkgs/development/python-modules/pybind11-mkdoc/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  flit-core,
+  docutils,
+  libclang,
+  clang,
+}:
+
+buildPythonPackage rec {
+  pname = "pybind11_mkdoc";
+  version = "0-unstable-2023-02-08";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pybind";
+    repo = "pybind11_mkdoc";
+    rev = "42fbf377824185e255b06d68fa70f4efcd569e2d";
+    hash = "sha256-rXcJkOrxOGr1Ou+BuQYZzJTw8BV3h71/uYkpnMbP3Q0=";
+  };
+
+  nativeBuildInputs = [ flit-core ];
+  propagatedBuildInputs = [
+    docutils
+    libclang
+  ];
+
+  meta = {
+    description = "Docstring extraction tool for pybind11 C++ bindings";
+    homepage = "https://github.com/pybind/pybind11_mkdoc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ phodina ];
+    mainProgram = "pybind11_mkdoc";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbd80431a5b1..5486919eef9d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12027,6 +12027,8 @@ self: super: with self; {
 
   pybind11-abseil = callPackage ../development/python-modules/pybind11-abseil { };
 
+  pybind11-mkdoc = callPackage ../development/python-modules/pybind11-mkdoc { };
+
   pybind11-protobuf = callPackage ../development/python-modules/pybind11-protobuf { };
 
   pybind11-stubgen = callPackage ../development/python-modules/pybind11-stubgen { };
