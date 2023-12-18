From: "Alexandre Acebedo" <alexandre@acebedo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cruft: init at 2.15.0
Date: Mon, 18 Dec 2023 18:55:31 +0000
Message-ID: <275243.patch.8ea126a4c4d1@nixpkgs.nixlore.dev>
In-Reply-To: <275243@nixpkgs.nixlore.dev>
References: <275243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275243/commits/8ea126a4c4d1dc33562aaeaf73821744423f1ed4
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cruft/default.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/cruft/default.nix

diff --git a/pkgs/development/python-modules/cruft/default.nix b/pkgs/development/python-modules/cruft/default.nix
new file mode 100644
index 000000000000..4b94ce11e2a7
--- /dev/null
+++ b/pkgs/development/python-modules/cruft/default.nix
@@ -0,0 +1,44 @@
+{ lib, python3Packages, fetchFromGitHub, fetchPypi }:
+let
+  # Pin the version of cookiecutter to 2.1.1, since upper versions seem to
+  # break cruft functionalities.
+  cookiecutter = python3Packages.cookiecutter.overridePythonAttrs
+    (oldAttrs: rec {
+      version = "2.1.1";
+      pname = "cookiecutter";
+      src = fetchPypi {
+        inherit pname version;
+        hash = "sha256-85gr6NnFPawSYYZAE/3sf4Ov0uQu3m9t0GnF4UnFQNU=";
+      };
+    });
+in python3Packages.buildPythonApplication rec {
+  pname = "cruft";
+  version = "2.15.0";
+
+  src = fetchFromGitHub {
+    repo = "cruft";
+    owner = "cruft";
+    rev = "${version}";
+    sha256 = "sha256-qIVyNMoI3LsoOV/6XPa60Y1vTRvkezesF7wF9WVSLGk=";
+  };
+
+  format = "pyproject";
+
+  nativeBuildInputs = with python3Packages; [ poetry-core ];
+
+  propagatedBuildInputs = with python3Packages; [
+    click
+    cookiecutter
+    gitpython
+    importlib-metadata
+    toml
+    typer
+  ];
+
+  meta = with lib; {
+    description = "A utility to maintain boilerplate separated from a intentionally written code";
+    homepage = "https://github.com/cruft/cruft";
+    license = licenses.mit;
+    maintainers = with maintainers; [ aacebedo avh4 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd2434bcb4df..f9af9d9ff1e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18927,6 +18927,8 @@ with pkgs;
     inherit (llvmPackages_8) llvm libclang;
   };
 
+  cruft = with python3Packages; toPythonApplication cruft;
+
   cscope = callPackage ../development/tools/misc/cscope { };
 
   csmith = callPackage ../development/tools/misc/csmith { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9f44f729a9e..56897cf8f121 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2417,6 +2417,8 @@ self: super: with self; {
 
   crownstone-uart = callPackage ../development/python-modules/crownstone-uart { };
 
+  cruft = callPackage ../development/python-modules/cruft { };
+
   cryptacular = callPackage ../development/python-modules/cryptacular { };
 
   cryptg = callPackage ../development/python-modules/cryptg { };
