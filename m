From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] python3Packages.drf-orjson-renderer: init at 1.7.3
Date: Wed, 02 Oct 2024 14:38:45 +0000
Message-ID: <345940.patch.4c2851f71593@nixpkgs.nixlore.dev>
In-Reply-To: <345940@nixpkgs.nixlore.dev>
References: <345940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345940/commits/4c2851f715935345ad8f0bd4256338ba5ea51054
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../drf-orjson-renderer/default.nix           | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/drf-orjson-renderer/default.nix

diff --git a/pkgs/development/python-modules/drf-orjson-renderer/default.nix b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
new file mode 100644
index 000000000000..a126bb6fc1f1
--- /dev/null
+++ b/pkgs/development/python-modules/drf-orjson-renderer/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchzip,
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
+  src = fetchzip {
+    url = "https://files.pythonhosted.org/packages/4d/3e/5cc16467d91087bf883cdbeb52a06f3a6fa59563ad09b9b84bac72d68716/drf_orjson_renderer-1.7.3.tar.gz";
+    hash = "sha256-KOR5GW30Oj8f6houoLHnTi4ZJt9n6o1a66CcApfCTJ4=";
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
index c1800dfbba93..ea104e007bbb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3726,6 +3726,8 @@ self: super: with self; {
 
   drf-nested-routers = callPackage ../development/python-modules/drf-nested-routers { };
 
+  drf-orjson-renderer = callPackage ../development/python-modules/drf-orjson-renderer { };
+
   drf-spectacular = callPackage ../development/python-modules/drf-spectacular { };
 
   drf-spectacular-sidecar = callPackage ../development/python-modules/drf-spectacular-sidecar { };
