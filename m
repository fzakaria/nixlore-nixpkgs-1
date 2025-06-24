From: "Amadej Kastelic" <amadejkastelic7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pytodotxt: init at 3.0.0
Date: Tue, 24 Jun 2025 12:18:45 +0000
Message-ID: <419544.patch.5012fd561564@nixpkgs.nixlore.dev>
In-Reply-To: <419544@nixpkgs.nixlore.dev>
References: <419544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419544/commits/5012fd56156455c67d424870323c69c19b1d40c2
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytodotxt/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytodotxt/default.nix

diff --git a/pkgs/development/python-modules/pytodotxt/default.nix b/pkgs/development/python-modules/pytodotxt/default.nix
new file mode 100644
index 000000000000..9552d1105c7c
--- /dev/null
+++ b/pkgs/development/python-modules/pytodotxt/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitea,
+  setuptools,
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pytodotxt";
+  version = "3.0.0";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "vonshednob";
+    repo = "pytodotxt";
+    tag = "v${version}";
+    hash = "sha256-f85PgMIMoR/HPPqTdwjymF1mE19pWaPMtSJNQ8UfvP0=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    unittestCheckHook
+  ];
+
+  unittestFlagsArray = [
+    "-s"
+    "tests"
+  ];
+
+  pythonImportsCheck = [ "pytodotxt" ];
+
+  meta = {
+    description = "Python library to access todo.txt-like task lists";
+    homepage = "https://vonshednob.cc/pytodotxt/";
+    changelog = "https://codeberg.org/vonshednob/pytodotxt/src/branch/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.amadejkastelic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e2bc6a2c695..91f8c089436f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14717,6 +14717,8 @@ self: super: with self; {
 
   pytmx = callPackage ../development/python-modules/pytmx { };
 
+  pytodotxt = callPackage ../development/python-modules/pytodotxt { };
+
   pytomlpp = callPackage ../development/python-modules/pytomlpp { };
 
   pytomorrowio = callPackage ../development/python-modules/pytomorrowio { };
