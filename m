From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.methodtools: init at 0.4.7
Date: Mon, 12 Aug 2024 12:50:02 +0000
Message-ID: <334128.patch.be71cac470b0@nixpkgs.nixlore.dev>
In-Reply-To: <334128@nixpkgs.nixlore.dev>
References: <334128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334128/commits/be71cac470b002d988ce5b3d945cf8809b2fcb9e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/methodtools/default.nix    | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/methodtools/default.nix

diff --git a/pkgs/development/python-modules/methodtools/default.nix b/pkgs/development/python-modules/methodtools/default.nix
new file mode 100644
index 000000000000..88898db177ee
--- /dev/null
+++ b/pkgs/development/python-modules/methodtools/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wirerope,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "methodtools";
+  version = "0.4.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "youknowone";
+    repo = "methodtools";
+    rev = version;
+    hash = "sha256-Y5VdYVSb3A+32waUUoIDDGW+AhRapN71pebTTlJC0es=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ wirerope ];
+
+  pythonImportsCheck = [ "methodtools" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  meta = with lib; {
+    description = "Expands the functools lru_cache to classes";
+    homepage = "https://github.com/youknowone/methodtools";
+    changelog = "https://github.com/youknowone/methodtools/releases/tag/${version}";
+    license = licenses.bsd2WithViews;
+    maintainers = with maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ba8645f626f..ae8f20bceb26 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7685,6 +7685,8 @@ self: super: with self; {
 
   meteofrance-api = callPackage ../development/python-modules/meteofrance-api { };
 
+  methodtools = callPackage ../development/python-modules/methodtools { };
+
   mezzanine = callPackage ../development/python-modules/mezzanine { };
 
   mf2py = callPackage ../development/python-modules/mf2py { };
