From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.drf-orjson-renderer: init at 1.7.3
Date: Fri, 03 Jan 2025 13:48:50 +0000
Message-ID: <370606.patch.6d3d248bed07@nixpkgs.nixlore.dev>
In-Reply-To: <370606@nixpkgs.nixlore.dev>
References: <370606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370606/commits/6d3d248bed0736de68ff00ef9b2e5aeb703a52d1
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6c5c370f5ea49a31b4bbb1d67a4a3e4a92c428cd)
---
 .../drf-orjson-renderer/default.nix           | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/drf-orjson-renderer/default.nix

diff --git a/pkgs/development/python-modules/drf-orjson-renderer/default.nix b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
new file mode 100644
index 000000000000..a234c66c9929
--- /dev/null
+++ b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+  djangorestframework,
+  orjson,
+}:
+
+buildPythonPackage {
+  pname = "drf-orjson-renderer";
+  version = "1.7.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "brianjbuck";
+    repo = "drf_orjson_renderer";
+    rev = "8885ef748f0152927106ee068375429774a519df";
+    hash = "sha256-opC7KcuTg7kdl8xy8H8ZszJb5nn8vJCpRUUIizdnYqU=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = false; # Tests are broken upstream (https://github.com/brianjbuck/drf_orjson_renderer/pull/26)
+  dependencies = [
+    django
+    djangorestframework
+    orjson
+  ];
+
+  pythonImportsCheck = [ "drf_orjson_renderer" ];
+
+  meta = {
+    description = "JSON renderer and parser for Django Rest Framework using the orjson library";
+    homepage = "https://github.com/brianjbuck/drf_orjson_renderer";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jvanbruegge ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b0ff0a43ef0..28371083db5c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3831,6 +3831,8 @@ self: super: with self; {
 
   drf-nested-routers = callPackage ../development/python-modules/drf-nested-routers { };
 
+  drf-orjson-renderer = callPackage ../development/python-modules/drf-orjson-renderer { };
+
   drf-spectacular = callPackage ../development/python-modules/drf-spectacular { };
 
   drf-spectacular-sidecar = callPackage ../development/python-modules/drf-spectacular-sidecar { };
