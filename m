From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pwdlib: init at 0.2.1
Date: Tue, 17 Jun 2025 03:48:28 +0000
Message-ID: <417426.patch.2f23cfb7145a@nixpkgs.nixlore.dev>
In-Reply-To: <417426@nixpkgs.nixlore.dev>
References: <417426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417426/commits/2f23cfb7145a46abdacb0dd88d992396d45b55ee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pwdlib/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pwdlib/default.nix

diff --git a/pkgs/development/python-modules/pwdlib/default.nix b/pkgs/development/python-modules/pwdlib/default.nix
new file mode 100644
index 000000000000..53c1e226daeb
--- /dev/null
+++ b/pkgs/development/python-modules/pwdlib/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  hatch-regex-commit,
+  pytestCheckHook,
+  pytest-cov-stub,
+  argon2-cffi,
+  bcrypt,
+}:
+
+buildPythonPackage rec {
+  pname = "pwdlib";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "frankie567";
+    repo = "pwdlib";
+    tag = "v${version}";
+    hash = "sha256-aPrgn5zfKk72QslGzb0acCNnZ7m3lyIBjvu4yhfZhSQ=";
+  };
+
+  build-system = [
+    hatchling
+    hatch-regex-commit
+  ];
+
+  dependencies = [
+    argon2-cffi
+    bcrypt
+  ];
+
+  pythonImportsCheck = [ "pwdlib" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  meta = {
+    description = "Modern password hashing for Python";
+    changelog = "https://github.com/frankie567/pwdlib/releases/tag/v${version}";
+    homepage = "https://github.com/frankie567/pwdlib";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36ecb5976625..ecab03765920 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11950,6 +11950,8 @@ self: super: with self; {
 
   pvo = callPackage ../development/python-modules/pvo { };
 
+  pwdlib = callPackage ../development/python-modules/pwdlib { };
+
   pweave = callPackage ../development/python-modules/pweave { };
 
   pwinput = callPackage ../development/python-modules/pwinput { };
