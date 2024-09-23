From: "MithicSpirit" <rpc01234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] autotrash: move to pkgs/by-name
Date: Mon, 23 Sep 2024 02:44:06 +0000
Message-ID: <343855.patch.5afc0a2d7d6b@nixpkgs.nixlore.dev>
In-Reply-To: <343855@nixpkgs.nixlore.dev>
References: <343855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343855/commits/5afc0a2d7d6b56a1c854043c15789c44ec9a7306
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotrash/package.nix         | 42 +++++++++++++++++
 .../python-modules/autotrash/default.nix      | 45 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 42 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/au/autotrash/package.nix
 delete mode 100644 pkgs/development/python-modules/autotrash/default.nix

diff --git a/pkgs/by-name/au/autotrash/package.nix b/pkgs/by-name/au/autotrash/package.nix
new file mode 100644
index 000000000000..c963703a9514
--- /dev/null
+++ b/pkgs/by-name/au/autotrash/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  pandoc,
+  installShellFiles,
+}:
+python3Packages.buildPythonPackage rec {
+  pname = "autotrash";
+  version = "0.4.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bneijt";
+    repo = "autotrash";
+    rev = "refs/tags/${version}";
+    hash = "sha256-qMU3jjBL5+fd9vKX5BIqES5AM8D/54aBOmdHFiBtfEo=";
+  };
+
+  build-system = [ python3Packages.poetry-core ];
+
+  nativeBuildInputs = [
+    installShellFiles
+    pandoc
+  ];
+  postBuild = "make -C doc autotrash.1";
+  postInstall = "installManPage doc/autotrash.1";
+
+  pythonImportsCheck = [ "autotrash" ];
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  meta = {
+    description = "Tool to automatically purge old trashed files";
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://bneijt.nl/pr/autotrash";
+    maintainers = with lib.maintainers; [
+      sigmanificient
+      mithicspirit
+    ];
+    mainProgram = "autotrash";
+  };
+}
diff --git a/pkgs/development/python-modules/autotrash/default.nix b/pkgs/development/python-modules/autotrash/default.nix
deleted file mode 100644
index 7bcf1f9272e9..000000000000
--- a/pkgs/development/python-modules/autotrash/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  poetry-core,
-  pandoc,
-  installShellFiles,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "autotrash";
-  version = "0.4.7";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "bneijt";
-    repo = "autotrash";
-    rev = "refs/tags/${version}";
-    hash = "sha256-qMU3jjBL5+fd9vKX5BIqES5AM8D/54aBOmdHFiBtfEo=";
-  };
-
-  build-system = [ poetry-core ];
-
-  nativeBuildInputs = [
-    installShellFiles
-    pandoc
-  ];
-  postBuild = "make -C doc autotrash.1";
-  postInstall = "installManPage doc/autotrash.1";
-
-  pythonImportsCheck = [ "autotrash" ];
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Tool to automatically purge old trashed files";
-    license = lib.licenses.gpl3Plus;
-    homepage = "https://bneijt.nl/pr/autotrash";
-    maintainers = with lib.maintainers; [
-      sigmanificient
-      mithicspirit
-    ];
-    mainProgram = "autotrash";
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d0c8f1966ac..84de40685b78 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1035,8 +1035,6 @@ self: super: with self; {
 
   autoslot = callPackage ../development/python-modules/autoslot { };
 
-  autotrash = callPackage ../development/python-modules/autotrash { };
-
   avahi = toPythonModule (pkgs.avahi.override {
     inherit python;
     withPython = true;
