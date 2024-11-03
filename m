From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] repocheck: move from python3Packages and refactor
Date: Sun, 03 Nov 2024 04:12:41 +0000
Message-ID: <353274.patch.be9227afa700@nixpkgs.nixlore.dev>
In-Reply-To: <353274@nixpkgs.nixlore.dev>
References: <353274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353274/commits/be9227afa70018684fd7f7ba88341c676b76b038
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/repocheck/package.nix         | 32 +++++++++++++++++++
 .../python-modules/repocheck/default.nix      | 25 ---------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 33 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/re/repocheck/package.nix
 delete mode 100644 pkgs/development/python-modules/repocheck/default.nix

diff --git a/pkgs/by-name/re/repocheck/package.nix b/pkgs/by-name/re/repocheck/package.nix
new file mode 100644
index 000000000000..846d7770dee5
--- /dev/null
+++ b/pkgs/by-name/re/repocheck/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "repocheck";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kynikos";
+    repo = "repocheck";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pCz+oAfDFyDeuXumfNzLTXnftM9+IG+lZzWSKtbZ9dg=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  pythonImportsCheck = [ "repocheck" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = with lib; {
+    inherit (src.meta) homepage;
+    description = "Check the status of code repositories under a root directory";
+    mainProgram = "repocheck";
+    license = licenses.gpl3Plus;
+  };
+}
diff --git a/pkgs/development/python-modules/repocheck/default.nix b/pkgs/development/python-modules/repocheck/default.nix
deleted file mode 100644
index 36cb829f3862..000000000000
--- a/pkgs/development/python-modules/repocheck/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage rec {
-  pname = "repocheck";
-  version = "1.0.0";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    sha256 = "1jc4v5zy7z7xlfmbfzvyzkyz893f5x2k6kvb3ni3rn2df7jqhc81";
-    rev = "ee48d0e88d3f5814d24a8d1f22d5d83732824688";
-    repo = "repocheck";
-    owner = "kynikos";
-  };
-
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "Check the status of code repositories under a root directory";
-    mainProgram = "repocheck";
-    license = licenses.gpl3Plus;
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6255cdb9559e..fbe15f318a1b 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -573,6 +573,7 @@ mapAliases ({
   recursivePthLoader = recursive-pth-loader; # added 2024-01-07
   rednose = throw "rednose is no longer maintained (since February 2018)"; # added 2023-08-06
   repeated_test = repeated-test; # added 2022-11-15
+  repocheck = throw "repocheck has been promoted to a top-level attribute name: `pkgs.repocheck`"; # Added 2024-11-03
   reportengine = throw "reportengine has been removed, since it is unmaintained and broken"; # added 2024-08-21
   repoze_lru = repoze-lru; # added 2023-11-11
   repoze_sphinx_autointerface = repoze-sphinx-autointerface; # added 2023-11-11
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e15b48dcb152..7c214cfe123b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13641,8 +13641,6 @@ self: super: with self; {
 
   replicate = callPackage ../development/python-modules/replicate { };
 
-  repocheck = callPackage ../development/python-modules/repocheck { };
-
   reportlab = callPackage ../development/python-modules/reportlab { };
 
   reportlab-qrcode = callPackage ../development/python-modules/reportlab-qrcode { };
