From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.pymorphy2-dicts-ru: refactor
Date: Mon, 13 Jan 2025 06:01:35 +0000
Message-ID: <373369.patch.a4a7a36c64d8@nixpkgs.nixlore.dev>
In-Reply-To: <373369@nixpkgs.nixlore.dev>
References: <373369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373369/commits/a4a7a36c64d8f8f12fc5defaa2cd02e743fe58ee
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymorphy2-dicts-ru/default.nix            | 31 +++++++++++++++++++
 .../python-modules/pymorphy2/dicts-ru.nix     | 24 --------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 32 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
 delete mode 100644 pkgs/development/python-modules/pymorphy2/dicts-ru.nix

diff --git a/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
new file mode 100644
index 000000000000..2d3cbd0af116
--- /dev/null
+++ b/pkgs/development/python-modules/pymorphy2-dicts-ru/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pymorphy2-dicts-ru";
+  version = "2.4.417127.4579844";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-eMrQOtymBQIavTh6Oy61FchRuG6UaCoe8jVKLHT8wZY=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pymorphy2_dicts_ru" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = {
+    description = "Russian dictionaries for pymorphy2";
+    homepage = "https://github.com/kmike/pymorphy2-dicts/";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymorphy2/dicts-ru.nix b/pkgs/development/python-modules/pymorphy2/dicts-ru.nix
deleted file mode 100644
index 438599051876..000000000000
--- a/pkgs/development/python-modules/pymorphy2/dicts-ru.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-}:
-
-buildPythonPackage rec {
-  pname = "pymorphy2-dicts-ru";
-  version = "2.4.417127.4579844";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-eMrQOtymBQIavTh6Oy61FchRuG6UaCoe8jVKLHT8wZY=";
-  };
-
-  pythonImportsCheck = [ "pymorphy2_dicts_ru" ];
-
-  meta = with lib; {
-    description = "Russian dictionaries for pymorphy2";
-    homepage = "https://github.com/kmike/pymorphy2-dicts/";
-    license = licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 851b3f9c7d5b..062ddc200d14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12123,7 +12123,7 @@ self: super: with self; {
 
   pymorphy2 = callPackage ../development/python-modules/pymorphy2 { };
 
-  pymorphy2-dicts-ru = callPackage ../development/python-modules/pymorphy2/dicts-ru.nix { };
+  pymorphy2-dicts-ru = callPackage ../development/python-modules/pymorphy2-dicts-ru { };
 
   pymorphy3 = callPackage ../development/python-modules/pymorphy3 { };
 
