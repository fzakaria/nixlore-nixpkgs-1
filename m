From: "Alexander" <blue.coral070@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.x3dh: init at 1.1.0
Date: Sun, 04 May 2025 20:56:39 +0000
Message-ID: <404210.patch.7ae41a1d593d@nixpkgs.nixlore.dev>
In-Reply-To: <404210@nixpkgs.nixlore.dev>
References: <404210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404210/commits/7ae41a1d593d9ef8682936ed0dbb6f31ee5fb8f6
X-GitHub-Login: Rodev007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/x3dh/default.nix           | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/x3dh/default.nix

diff --git a/pkgs/development/python-modules/x3dh/default.nix b/pkgs/development/python-modules/x3dh/default.nix
new file mode 100644
index 000000000000..7dccc3edf2bb
--- /dev/null
+++ b/pkgs/development/python-modules/x3dh/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  xeddsa,
+  cryptography,
+  pydantic,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+buildPythonPackage rec {
+  pname = "x3dh";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "python-x3dh";
+    tag = "v${version}";
+    hash = "sha256-/hC1Kze4yBOlgbWJcGddcYty9fqwZ08Lyi0IiqSDibI=";
+  };
+
+  strictDeps = true;
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    xeddsa
+    cryptography
+    pydantic
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "x3dh" ];
+
+  meta = {
+    description = "Python Implementation of the Extended Triple Diffie-Hellman key Agreement Protocol";
+    homepage = "https://github.com/Syndace/python-x3dh";
+    changelog = "https://github.com/Syndace/python-x3dh/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = with lib.teams; [ ngi ];
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cbe1e52e24ae..da8ef8d30614 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19106,6 +19106,8 @@ self: super: with self; {
 
   x256 = callPackage ../development/python-modules/x256 { };
 
+  x3dh = callPackage ../development/python-modules/x3dh { };
+
   x690 = callPackage ../development/python-modules/x690 { };
 
   xapian = callPackage ../development/python-modules/xapian { inherit (pkgs) xapian; };
