From: "Matt Wittmann" <mcwitt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.magicattr: init at 0.1.6
Date: Wed, 30 Apr 2025 22:52:11 +0000
Message-ID: <403166.patch.d3aabe8dafeb@nixpkgs.nixlore.dev>
In-Reply-To: <403166@nixpkgs.nixlore.dev>
References: <403166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403166/commits/d3aabe8dafebb61204cdd495d799db23023eac7f
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/magicattr/default.nix      | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/magicattr/default.nix

diff --git a/pkgs/development/python-modules/magicattr/default.nix b/pkgs/development/python-modules/magicattr/default.nix
new file mode 100644
index 000000000000..fa656fae96bb
--- /dev/null
+++ b/pkgs/development/python-modules/magicattr/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "magicattr";
+  version = "0.1.6";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "frmdstryr";
+    repo = "magicattr";
+    tag = "v${version}";
+    hash = "sha256-hV425AnXoYL3oSYMhbXaF8VRe/B1s5f5noAZYz4MMwc=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests.py"
+  ];
+
+  pythonImportsCheck = [
+    "magicattr"
+  ];
+
+  meta = {
+    description = "A getattr and setattr that works on nested objects, lists, dicts, and any combination thereof without resorting to eval";
+    homepage = "https://github.com/frmdstryr/magicattr";
+    changelog = "https://github.com/frmdstryr/magicattr/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mcwitt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7fcb553cdedb..1955a2e8a40d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8728,6 +8728,8 @@ self: super: with self; {
     callPackage ../development/python-modules/magic-wormhole-transit-relay
       { };
 
+  magicattr = callPackage ../development/python-modules/magicattr { };
+
   magicgui = callPackage ../development/python-modules/magicgui { };
 
   magika = callPackage ../development/python-modules/magika { };
