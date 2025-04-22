From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [python313Packages.]scspell: init at 2.3
Date: Tue, 22 Apr 2025 07:33:25 +0000
Message-ID: <400760.patch.b24513b56e0c@nixpkgs.nixlore.dev>
In-Reply-To: <400760@nixpkgs.nixlore.dev>
References: <400760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400760/commits/b24513b56e0ca28a14f8759557544e4ffb172d54
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scspell/package.nix           |  1 +
 .../python-modules/scspell/default.nix        | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/sc/scspell/package.nix
 create mode 100644 pkgs/development/python-modules/scspell/default.nix

diff --git a/pkgs/by-name/sc/scspell/package.nix b/pkgs/by-name/sc/scspell/package.nix
new file mode 100644
index 000000000000..4910e200fd9a
--- /dev/null
+++ b/pkgs/by-name/sc/scspell/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: with python3Packages; toPythonApplication scspell
diff --git a/pkgs/development/python-modules/scspell/default.nix b/pkgs/development/python-modules/scspell/default.nix
new file mode 100644
index 000000000000..01b91ef12d6d
--- /dev/null
+++ b/pkgs/development/python-modules/scspell/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pyxdg,
+  setuptools,
+  versionCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "scspell";
+  version = "2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "myint";
+    repo = "scspell";
+    tag = "v${version}";
+    hash = "sha256-XiUdz+uHOJlqo+TWd1V/PvzkGJ2kPXzJJSe5Smfdgec=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyxdg
+  ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  versionCheckProgramArg = "--version";
+
+  pythonImportsCheck = [ "scspell" ];
+
+  meta = {
+    description = "A spell checker for source code";
+    homepage = "https://github.com/myint/scspell";
+    license = lib.licenses.gpl2;
+    maintainers = with lib.maintainers; [ guelakais ];
+    mainProgram = "scspell";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a86891b0e65..2fc8a1aaa565 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15493,6 +15493,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate;
   };
 
+  scspell = callPackage ../development/python-modules/scspell { };
+
   sdds = callPackage ../development/python-modules/sdds { };
 
   sdjson = callPackage ../development/python-modules/sdjson { };
