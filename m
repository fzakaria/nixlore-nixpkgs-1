From: "Andrei Lapshin" <alapshin@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python313Packages.petl: init at 1.7.15
Date: Mon, 06 Jan 2025 20:10:21 +0000
Message-ID: <371541.patch.936dce88cbd8@nixpkgs.nixlore.dev>
In-Reply-To: <371541@nixpkgs.nixlore.dev>
References: <371541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371541/commits/936dce88cbd8d5234d94d0804f3983d6c81f4d92
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/petl/default.nix           | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/petl/default.nix

diff --git a/pkgs/development/python-modules/petl/default.nix b/pkgs/development/python-modules/petl/default.nix
new file mode 100644
index 000000000000..a881bf260a35
--- /dev/null
+++ b/pkgs/development/python-modules/petl/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+}:
+
+buildPythonPackage rec {
+  pname = "petl";
+  version = "1.7.15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "petl-developers";
+    repo = "petl";
+    tag = "v${version}";
+    hash = "sha256-zTE6s19/xcu7noT+qQXYrJ8ldrSQVi3AunDKoOMB2Qs=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "petl"
+  ];
+
+  meta = {
+    homepage = "https://github.com/petl-developers/petl";
+    changelog = "https://github.com/petl-developers/petl/releases/tag/${src.tag}";
+    description = "Python package for extracting, transforming and loading tables of data";
+    license = lib.licenses.mit;
+    mainProgram = "petl";
+    maintainers = with lib.maintainers; [
+      alapshin
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75eb7acec0bf..7522087f2c5f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9570,6 +9570,8 @@ self: super: with self; {
 
   nyt-games = callPackage ../development/python-modules/nyt-games { };
 
+  petl = callPackage ../development/python-modules/petl { };
+
   plugp100 = callPackage ../development/python-modules/plugp100 {};
 
   python-bugzilla = callPackage ../development/python-modules/python-bugzilla { };
