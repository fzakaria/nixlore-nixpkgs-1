From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.pymorphy3: refactor
Date: Mon, 13 Jan 2025 06:01:38 +0000
Message-ID: <373369.patch.d458141b1b12@nixpkgs.nixlore.dev>
In-Reply-To: <373369@nixpkgs.nixlore.dev>
References: <373369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373369/commits/d458141b1b12f16571dd2bdcf32267a6953da65b
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pymorphy3-dicts-uk/default.nix            | 31 +++++++++++++++++++
 .../python-modules/pymorphy3/dicts-uk.nix     | 27 ----------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 32 insertions(+), 28 deletions(-)
 create mode 100644 pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
 delete mode 100644 pkgs/development/python-modules/pymorphy3/dicts-uk.nix

diff --git a/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
new file mode 100644
index 000000000000..7f1a481ab4a6
--- /dev/null
+++ b/pkgs/development/python-modules/pymorphy3-dicts-uk/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pymorphy3-dicts-uk";
+  version = "2.4.1.1.1663094765";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-s5RaNBNuGTgGzeZXuicdiKYHYedRN8E9E4qNFCqNEqw=";
+  };
+
+  build-system = [ setuptools ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "pymorphy3_dicts_uk" ];
+
+  meta = {
+    description = "Ukrainian dictionaries for pymorphy3";
+    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jboy ];
+  };
+}
diff --git a/pkgs/development/python-modules/pymorphy3/dicts-uk.nix b/pkgs/development/python-modules/pymorphy3/dicts-uk.nix
deleted file mode 100644
index 62260cbc262d..000000000000
--- a/pkgs/development/python-modules/pymorphy3/dicts-uk.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  buildPythonPackage,
-}:
-
-buildPythonPackage rec {
-  pname = "pymorphy3-dicts-uk";
-  version = "2.4.1.1.1663094765";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-s5RaNBNuGTgGzeZXuicdiKYHYedRN8E9E4qNFCqNEqw=";
-  };
-
-  # has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [ "pymorphy3_dicts_uk" ];
-
-  meta = with lib; {
-    description = "Ukrainian dictionaries for pymorphy3";
-    homepage = "https://github.com/no-plagiarism/pymorphy3-dicts";
-    license = licenses.mit;
-    maintainers = with maintainers; [ jboy ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d53f3bc11eb9..4e1cde690152 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12129,7 +12129,7 @@ self: super: with self; {
 
   pymorphy3-dicts-ru = callPackage ../development/python-modules/pymorphy3-dicts-ru { };
 
-  pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3/dicts-uk.nix { };
+  pymorphy3-dicts-uk = callPackage ../development/python-modules/pymorphy3-dicts-uk { };
 
   pympler = callPackage ../development/python-modules/pympler { };
 
