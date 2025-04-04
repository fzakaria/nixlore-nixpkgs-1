From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python-transip: init at 0.6.0
Date: Fri, 04 Apr 2025 14:20:36 +0000
Message-ID: <396048.patch.43a13b990e32@nixpkgs.nixlore.dev>
In-Reply-To: <396048@nixpkgs.nixlore.dev>
References: <396048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396048/commits/43a13b990e320e523e128a5e1a943ac2294332e1
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-transip/default.nix | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/python-modules/python-transip/default.nix

diff --git a/pkgs/development/python-modules/python-transip/default.nix b/pkgs/development/python-modules/python-transip/default.nix
new file mode 100644
index 000000000000..95c3997123c1
--- /dev/null
+++ b/pkgs/development/python-modules/python-transip/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  requests,
+  cryptography,
+  responses,
+}:
+buildPythonPackage rec {
+  pname = "python-transip";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "roaldnefs";
+    repo = "python-transip";
+    tag = "v${version}";
+    hash = "sha256-HjlUwItkR81dyFGfY/YbHXI5k/IWUgzfikw5i4+yNWU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    requests
+    cryptography
+  ];
+
+  pythonImportsCheck = [
+    "transip"
+  ];
+
+  nativeCheckInputs = [
+    responses
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python wrapper for the TransIP REST API V6";
+    homepage = "https://github.com/roaldnefs/python-transip";
+    changelog = "https://github.com/roaldnefs/python-transip/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.lgpl3;
+    maintainers = [ lib.maintainers.provokateurin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23bce3243eca..91357bc83f53 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14210,6 +14210,8 @@ self: super: with self; {
 
   python-toolbox = callPackage ../development/python-modules/python-toolbox { };
 
+  python-transip = callPackage ../development/python-modules/python-transip { };
+
   python-troveclient = callPackage ../development/python-modules/python-troveclient { };
 
   python-trovo = callPackage ../development/python-modules/python-trovo { };
