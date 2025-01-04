From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python312Packages.pyjvcprojector: init at 1.1.2
Date: Sat, 04 Jan 2025 00:28:04 +0000
Message-ID: <370761.patch.a44a3bc54a62@nixpkgs.nixlore.dev>
In-Reply-To: <370761@nixpkgs.nixlore.dev>
References: <370761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370761/commits/a44a3bc54a62523a4064a7a5a4e4ed4e510bafe1
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjvcprojector/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyjvcprojector/default.nix

diff --git a/pkgs/development/python-modules/pyjvcprojector/default.nix b/pkgs/development/python-modules/pyjvcprojector/default.nix
new file mode 100644
index 000000000000..470b56b669cb
--- /dev/null
+++ b/pkgs/development/python-modules/pyjvcprojector/default.nix
@@ -0,0 +1,43 @@
+{
+  aiodns,
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pyjvcprojector";
+  version = "1.1.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SteveEasley";
+    repo = "pyjvcprojector";
+    tag = "v${version}";
+    hash = "sha256-ow9pCigbQpxLibIq1hsRifXuzJfbWnqpWmnkM5lC3I4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiodns
+  ];
+
+  pythonImportsCheck = [ "jvcprojector" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  meta = {
+    changelog = "https://github.com/SteveEasley/pyjvcprojector/releases/tag/${src.tag}";
+    description = "Python library for controlling a JVC Projector over a network connection";
+    homepage = "https://github.com/SteveEasley/pyjvcprojector";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 959365d03a30..0a09e942c9d6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11882,6 +11882,8 @@ self: super: with self; {
 
   pyjsparser = callPackage ../development/python-modules/pyjsparser { };
 
+  pyjvcprojector = callPackage ../development/python-modules/pyjvcprojector { };
+
   pyjwkest = callPackage ../development/python-modules/pyjwkest { };
 
   pyjwt = callPackage ../development/python-modules/pyjwt { };
