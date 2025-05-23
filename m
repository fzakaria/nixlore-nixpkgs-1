From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cs50: init at 9.4.0
Date: Fri, 23 May 2025 17:30:12 +0000
Message-ID: <410240.patch.f84a5f1265bc@nixpkgs.nixlore.dev>
In-Reply-To: <410240@nixpkgs.nixlore.dev>
References: <410240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410240/commits/f84a5f1265bc81172eb79a116a2ce9b4717ffaba
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cs50/default.nix           | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/cs50/default.nix

diff --git a/pkgs/development/python-modules/cs50/default.nix b/pkgs/development/python-modules/cs50/default.nix
new file mode 100644
index 000000000000..9159e9707599
--- /dev/null
+++ b/pkgs/development/python-modules/cs50/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flask,
+  packaging,
+  setuptools,
+  sqlalchemy,
+  sqlparse,
+  termcolor,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "cs50";
+  version = "9.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "cs50";
+    repo = "python-cs50";
+    tag = "v${version}";
+    hash = "sha256-g7ws5ikzLt2ciS0QTPTJDRAqePyYPDCYIpJuwnWHJNQ=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    flask
+    packaging
+    sqlalchemy
+    sqlparse
+    termcolor
+  ];
+
+  # Tests require docker containers, which are pulled from the internet.
+  pythonImportsCheck = [ "cs50" ];
+
+  meta = {
+    description = "CS50 Library for Python";
+    homepage = "https://github.com/cs50/python-cs50/";
+    changelog = "https://github.com/cs50/python-cs50/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      amadejkastelic
+      ethancedwards8
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1088b0f44464..c9b46820b977 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3230,6 +3230,8 @@ self: super: with self; {
 
   crytic-compile = callPackage ../development/python-modules/crytic-compile { };
 
+  cs50 = callPackage ../development/python-modules/cs50 { };
+
   csaf-tool = callPackage ../development/python-modules/csaf-tool { };
 
   csaps = callPackage ../development/python-modules/csaps { };
