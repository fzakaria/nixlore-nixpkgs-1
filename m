From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyeasee: init at 0.8.11
Date: Sun, 22 Dec 2024 14:15:53 +0000
Message-ID: <367381.patch.18f8ad2a1f3a@nixpkgs.nixlore.dev>
In-Reply-To: <367381@nixpkgs.nixlore.dev>
References: <367381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367381/commits/18f8ad2a1f3a71d0aa387ead1be264268c2b6f5e
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyeasee/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyeasee/default.nix

diff --git a/pkgs/development/python-modules/pyeasee/default.nix b/pkgs/development/python-modules/pyeasee/default.nix
new file mode 100644
index 000000000000..3c136fbf7f5b
--- /dev/null
+++ b/pkgs/development/python-modules/pyeasee/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytestCheckHook,
+  pytest-asyncio,
+  aioresponses,
+  aiohttp,
+  pysignalr,
+}:
+
+buildPythonPackage rec {
+  pname = "pyeasee";
+  version = "0.8.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nordicopen";
+    repo = "pyeasee";
+    tag = "v${version}";
+    hash = "sha256-C6aSDh5HKBozzy3FAP7cnmReMnDwW7Zj7dlAgh0Nw8E=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    aioresponses
+    pytest-asyncio
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    pysignalr
+  ];
+
+  meta = {
+    description = "Easee EV charger API python library";
+    homepage = "https://github.com/nordicopen/pyeasee";
+    changelog = "https://github.com/nordicopen/pyeasee/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dandellion ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 868696153ff8..68528c65215e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12845,6 +12845,8 @@ self: super: with self; {
 
   pyeapi = callPackage ../development/python-modules/pyeapi { };
 
+  pyeasee = callPackage ../development/python-modules/pyeasee { };
+
   pyebox = callPackage ../development/python-modules/pyebox { };
 
   pyebus = callPackage ../development/python-modules/pyebus { };
