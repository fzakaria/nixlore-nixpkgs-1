From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [python313Packages.]scspell: init at 2.3
Date: Fri, 11 Apr 2025 07:03:54 +0000
Message-ID: <397878.patch.30667074d789@nixpkgs.nixlore.dev>
In-Reply-To: <397878@nixpkgs.nixlore.dev>
References: <397878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397878/commits/30667074d78911494c8804bbf2d91a37ff6896ff
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scspell/package.nix           |  1 +
 .../python-modules/scspell/default.nix        | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 71 insertions(+)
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
index 000000000000..39dca848515f
--- /dev/null
+++ b/pkgs/development/python-modules/scspell/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  pyxdg,
+  setuptools,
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
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  passthru.tests = {
+    version = {
+      command = [
+        "scspell"
+        "--version"
+      ];
+    };
+    help = {
+      command = [
+        "scspell"
+        "--help"
+      ];
+    };
+    basic-check = {
+      command = ''
+        export HOME=$TMPDIR
+        cat > test_file.py << 'EOF'
+        def hello_world():
+            print("Hello, world!")
+        EOF
+        scspell test_file.py
+      '';
+    };
+    updateScript = nix-update-script {
+      attrPath = "pythonPackages.${pname}";
+    };
+  };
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
index 1db0068664d9..668f2b4dd91b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15493,6 +15493,8 @@ self: super: with self; {
     inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate;
   };
 
+  scspell = callPackage ../development/python-modules/scspell { };
+
   sdds = callPackage ../development/python-modules/sdds { };
 
   sdjson = callPackage ../development/python-modules/sdjson { };
