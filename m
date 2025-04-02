From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlint: move to by-name
Date: Wed, 02 Apr 2025 13:23:40 +0000
Message-ID: <395485.patch.a3d845106efa@nixpkgs.nixlore.dev>
In-Reply-To: <395485@nixpkgs.nixlore.dev>
References: <395485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395485/commits/a3d845106efa21af90308b6024cced80fb142bc7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/gitlint/default.nix    | 57 -------------------
 pkgs/by-name/gi/gitlint/package.nix           | 57 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 57 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitlint/default.nix
 create mode 100644 pkgs/by-name/gi/gitlint/package.nix

diff --git a/pkgs/applications/version-management/gitlint/default.nix b/pkgs/applications/version-management/gitlint/default.nix
deleted file mode 100644
index a23e4476d90e..000000000000
--- a/pkgs/applications/version-management/gitlint/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  gitMinimal,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "gitlint";
-  version = "0.19.1";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "jorisroovers";
-    repo = "gitlint";
-    tag = "v${version}";
-    hash = "sha256-4SGkkC4LjZXTDXwK6jMOIKXR1qX76CasOwSqv8XUrjs=";
-  };
-
-  # Upstream split the project into gitlint and gitlint-core to
-  # simplify the dependency handling
-  sourceRoot = "${src.name}/gitlint-core";
-
-  nativeBuildInputs = with python3.pkgs; [
-    hatch-vcs
-    hatchling
-  ];
-
-  propagatedBuildInputs = with python3.pkgs; [
-    arrow
-    click
-    sh
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    gitMinimal
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [
-    "gitlint"
-  ];
-
-  meta = with lib; {
-    description = "Linting for your git commit messages";
-    homepage = "https://jorisroovers.com/gitlint/";
-    changelog = "https://github.com/jorisroovers/gitlint/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      ethancedwards8
-      fab
-      matthiasbeyer
-    ];
-    mainProgram = "gitlint";
-  };
-}
diff --git a/pkgs/by-name/gi/gitlint/package.nix b/pkgs/by-name/gi/gitlint/package.nix
new file mode 100644
index 000000000000..a23e4476d90e
--- /dev/null
+++ b/pkgs/by-name/gi/gitlint/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  gitMinimal,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gitlint";
+  version = "0.19.1";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "jorisroovers";
+    repo = "gitlint";
+    tag = "v${version}";
+    hash = "sha256-4SGkkC4LjZXTDXwK6jMOIKXR1qX76CasOwSqv8XUrjs=";
+  };
+
+  # Upstream split the project into gitlint and gitlint-core to
+  # simplify the dependency handling
+  sourceRoot = "${src.name}/gitlint-core";
+
+  nativeBuildInputs = with python3.pkgs; [
+    hatch-vcs
+    hatchling
+  ];
+
+  propagatedBuildInputs = with python3.pkgs; [
+    arrow
+    click
+    sh
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    gitMinimal
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "gitlint"
+  ];
+
+  meta = with lib; {
+    description = "Linting for your git commit messages";
+    homepage = "https://jorisroovers.com/gitlint/";
+    changelog = "https://github.com/jorisroovers/gitlint/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      ethancedwards8
+      fab
+      matthiasbeyer
+    ];
+    mainProgram = "gitlint";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b6f0798ba1e4..01cee5c744ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1385,8 +1385,6 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  gitlint = python3Packages.callPackage ../applications/version-management/gitlint { };
-
   gitmux = callPackage ../applications/version-management/gitmux { };
 
   gittyup = libsForQt5.callPackage ../applications/version-management/gittyup { };
