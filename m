From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.siphash24: init at 1.7
Date: Sun, 02 Mar 2025 18:07:01 +0000
Message-ID: <386440.patch.190100c498cb@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440/commits/190100c498cb25e462f49482f4d291d0b129c819
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/siphash24/default.nix      | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++-
 2 files changed, 56 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/siphash24/default.nix

diff --git a/pkgs/development/python-modules/siphash24/default.nix b/pkgs/development/python-modules/siphash24/default.nix
new file mode 100644
index 000000000000..f700a76b6123
--- /dev/null
+++ b/pkgs/development/python-modules/siphash24/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  meson,
+  meson-python,
+  cython,
+  pkg-config,
+  c-siphash,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  version = "1.7";
+  pname = "siphash24";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dnicolodi";
+    repo = "python-siphash24";
+    tag = "v${version}";
+    hash = "sha256-/7XrRD4e7jLTUY/8mBbJ4dSo5P6pj8GRpSreIOZpKp0=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  build-system = [
+    meson
+    meson-python
+    cython
+  ];
+
+  buildInputs = [
+    c-siphash
+  ];
+
+  pythonImportsCheck = [
+    "siphash24"
+  ];
+
+  pytestFlagsArray = [ "test.py" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    homepage = "https://github.com/dnicolodi/python-siphash24";
+    description = "Streaming-capable SipHash Implementation";
+    changelog = "https://github.com/dnicolodi/python-siphash24/releases/tag/${src.tag}";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ccc3fb12e80c..9dc865d832d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15146,10 +15146,12 @@ self: super: with self; {
 
   sip = callPackage ../development/python-modules/sip { };
 
-  siphashc = callPackage ../development/python-modules/siphashc { };
-
   sip4 = callPackage ../development/python-modules/sip/4.x.nix { };
 
+  siphash24 = callPackage ../development/python-modules/siphash24 { };
+
+  siphashc = callPackage ../development/python-modules/siphashc { };
+
   sipyco = callPackage ../development/python-modules/sipyco { };
 
   sirius = toPythonModule (pkgs.sirius.override {
