From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.pymorphy3-dicts-ru: refactor
Date: Mon, 13 Jan 2025 06:01:37 +0000
Message-ID: <373369.patch.687159c5b12c@nixpkgs.nixlore.dev>
In-Reply-To: <373369@nixpkgs.nixlore.dev>
References: <373369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373369/commits/687159c5b12c484de6a41f5b01197bc36e8d9a6d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymorphy3-dicts-ru/default.nix            | 31 +++++++++++++++++++
 .../python-modules/pymorphy3/dicts-ru.nix     | 27 ----------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 32 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
 delete mode 100644 pkgs/development/python-modules/pymorphy3/dicts-ru.nix

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
new file mode 100644
index 000000000000..a9ee8ad6bd05
--- /dev/null
+++ b/pkgs/development/python-modules/pymorphy3-dicts-ru/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pymorphy3-dicts-ru";
+  version = "2.4.417150.4580142";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Oas3nUypBbr+1Q9a/Do95vlkNgV3b7yrxNMIjU7TgrA=";
+  };
+
+  build-system = [ setuptools ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pymorphy3_dicts_ru" ];
+
+  meta = {
+    description = "Russian dictionaries for pymorphy3";
+    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jboy ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymorphy3/dicts-ru.nix b/pkgs/development/python-modules/pymorphy3/dicts-ru.nix
deleted file mode 100644
index 6206a0cfe472..000000000000
--- a/pkgs/development/python-modules/pymorphy3/dicts-ru.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-}:
-
-buildPythonPackage rec {
-  pname = "pymorphy3-dicts-ru";
-  version = "2.4.417150.4580142";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-Oas3nUypBbr+1Q9a/Do95vlkNgV3b7yrxNMIjU7TgrA=";
-  };
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pymorphy3_dicts_ru" ];
-
-  meta = with lib; {
-    description = "Russian dictionaries for pymorphy3";
-    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jboy ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 062ddc200d14..d53f3bc11eb9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12127,7 +12127,7 @@ self: super: with self; {
 
   pymorphy3 = callPackage ../development/python-modules/pymorphy3 { };
 
-  pymorphy3-dicts-ru = callPackage ../development/python-modules/pymorphy3/dicts-ru.nix { };
+  pymorphy3-dicts-ru = callPackage ../development/python-modules/pymorphy3-dicts-ru { };
 
   pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3/dicts-uk.nix { };
 
