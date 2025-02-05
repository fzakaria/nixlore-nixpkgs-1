From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.scikit-base: init at 0.12.1
Date: Wed, 05 Feb 2025 05:04:56 +0000
Message-ID: <379493.patch.7952b17259db@nixpkgs.nixlore.dev>
In-Reply-To: <379493@nixpkgs.nixlore.dev>
References: <379493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379493/commits/7952b17259db0d8520e865a388da26fe18568744
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-base/default.nix    | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-base/default.nix

diff --git a/pkgs/development/python-modules/scikit-base/default.nix b/pkgs/development/python-modules/scikit-base/default.nix
new file mode 100644
index 000000000000..acf4b9332b95
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-base/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  toml,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "scikit-base";
+  version = "0.12.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sktime";
+    repo = "skbase";
+    tag = "v${version}";
+    hash = "sha256-UGYkYhgo6LzlZTg6YDehJXd4D5p8FfUgWPdlW4PPOdI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ toml ];
+
+  pythonImportsCheck = [ "skbase" ];
+
+  meta = with lib; {
+    description = "Base classes for creating scikit-learn-like parametric objects, and tools for working with them";
+    homepage = "https://github.com/sktime/skbase";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ kirillrdy ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 394044814e2a..78aed0ef33c8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14593,6 +14593,8 @@ self: super: with self; {
 
   scim2-tester = callPackage ../development/python-modules/scim2-tester { };
 
+  scikit-base = callPackage ../development/python-modules/scikit-base { };
+
   scikit-bio = callPackage ../development/python-modules/scikit-bio { };
 
   scikit-build = callPackage ../development/python-modules/scikit-build { };
