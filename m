From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proselint: migrate to by-name, modernize, adopt
Date: Fri, 14 Feb 2025 19:02:52 +0000
Message-ID: <382117.patch.45546084f346@nixpkgs.nixlore.dev>
In-Reply-To: <382117@nixpkgs.nixlore.dev>
References: <382117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382117/commits/45546084f346ca7f99d41973ed0e9ab0dc73f670
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proselint/package.nix | 39 +++++++++++++++++++++++++++
 pkgs/tools/text/proselint/default.nix | 37 -------------------------
 pkgs/top-level/all-packages.nix       |  5 ----
 3 files changed, 39 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/pr/proselint/package.nix
 delete mode 100644 pkgs/tools/text/proselint/default.nix

diff --git a/pkgs/by-name/pr/proselint/package.nix b/pkgs/by-name/pr/proselint/package.nix
new file mode 100644
index 000000000000..a8b3b773b0ab
--- /dev/null
+++ b/pkgs/by-name/pr/proselint/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  writableTmpDirAsHomeHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "proselint";
+  version = "0.14.0";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "amperser";
+    repo = "proselint";
+    tag = version;
+    hash = "sha256-bI5gkckXUa640GOb5U5NW4i2op4fn0LKoPHFSIwbheM=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  dependencies = [ python3Packages.click ];
+
+  nativeCheckInputs = [
+    python3Packages.pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "proselint" ];
+
+  meta = {
+    description = "Linter for prose";
+    mainProgram = "proselint";
+    homepage = "https://github.com/amperser/proselint";
+    changelog = "https://github.com/amperser/proselint/releases/tag/${version}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.pbsds ];
+  };
+}
diff --git a/pkgs/tools/text/proselint/default.nix b/pkgs/tools/text/proselint/default.nix
deleted file mode 100644
index f78e46f6a2b0..000000000000
--- a/pkgs/tools/text/proselint/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchurl,
-  buildPythonApplication,
-  click,
-}:
-buildPythonApplication rec {
-  pname = "proselint";
-  version = "0.14.0";
-
-  doCheck = false; # fails to pass because it tries to run in home directory
-  format = "pyproject";
-
-  src = fetchurl {
-    url = "mirror://pypi/p/proselint/${pname}-${version}.tar.gz";
-    sha256 = "YklkJyvqFHZ+XfJWHYfdMHZ5OMjLUvsjWFvDdYBoDoY=";
-  };
-
-  nativeBuildInputs = [ python3Packages.poetry-core ];
-  propagatedBuildInputs = [ click ];
-
-  meta = with lib; {
-    description = "A linter for prose.";
-    mainProgram = "proselint";
-
-    homepage = "https://github.com/amperser/proselint";
-    changelog = "https://github.com/amperser/proselint/blob/main/CHANGELOG.md#proselint${
-      lib.replaceStrings [ "." ] [ "" ] version
-    }";
-
-    downloadPage = "https://pypi.org/project/proselint/${version}/#files";
-
-    license = licenses.bsd3;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 111a1449b895..2672ab94ed8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10281,11 +10281,6 @@ with pkgs;
 
   proj_7 = callPackage ../development/libraries/proj/7.nix { };
 
-  proselint = callPackage ../tools/text/proselint {
-    inherit (python3Packages)
-    buildPythonApplication click;
-  };
-
   prospector = callPackage ../development/tools/prospector { };
 
   protobuf = protobuf_29;
