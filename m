From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.tessie-api: init at 0.1.2
Date: Sun, 06 Jul 2025 18:08:25 +0000
Message-ID: <422987.patch.3da49d9d85c0@nixpkgs.nixlore.dev>
In-Reply-To: <422987@nixpkgs.nixlore.dev>
References: <422987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422987/commits/3da49d9d85c087ff58e859a5c5f73c507ccce814
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tessie-api/default.nix     | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/tessie-api/default.nix

diff --git a/pkgs/development/python-modules/tessie-api/default.nix b/pkgs/development/python-modules/tessie-api/default.nix
new file mode 100644
index 000000000000..36ab73a4abcb
--- /dev/null
+++ b/pkgs/development/python-modules/tessie-api/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiohttp,
+  pythonOlder,
+  hatchling,
+  pytz,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "tessie-api";
+  version = "0.1.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchFromGitHub {
+    owner = "andrewgierens";
+    repo = "tessie_python_api";
+    tag = version;
+    hash = "sha256-uY52SSG2u4lcX9X7Ql/pn31uOwpqIy3kkuLMvsFBA3s=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    aiohttp
+    pytz
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "tessie_api" ];
+
+  # Tests require API credentials
+  doCheck = false;
+
+  meta = {
+    description = "Python wrapper for the Tessie API";
+    homepage = "https://github.com/andrewgierens/tessie_python_api";
+    changelog = "https://github.com/andrewgierens/tessie_python_api/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4e739e70e5b..05eca24caf40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17669,6 +17669,8 @@ self: super: with self; {
 
   tesserocr = callPackage ../development/python-modules/tesserocr { };
 
+  tessie-api = callPackage ../development/python-modules/tessie-api { };
+
   test-results-parser = callPackage ../development/python-modules/test-results-parser { };
 
   test-tube = callPackage ../development/python-modules/test-tube { };
