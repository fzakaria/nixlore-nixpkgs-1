From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/74] python3Packages.symforce: init at 0.10.1
Date: Fri, 30 May 2025 06:59:26 +0000
Message-ID: <412266.patch.e6b8a81f1bea@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/e6b8a81f1bea58257dfb81edc1d434c3e4ce03eb
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/symforce/default.nix       | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/symforce/default.nix

diff --git a/pkgs/development/python-modules/symforce/default.nix b/pkgs/development/python-modules/symforce/default.nix
new file mode 100644
index 000000000000..2231c2f362ed
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  git,
+  cmake,
+  pip,
+  setuptools-scm,
+  argh,
+  eigen,
+  catch2_3,
+}:
+
+# TODO: This is WIP
+# TODO: Unvendor dependencies from third_party
+buildPythonPackage rec {
+  pname = "symforce";
+  version = "0.12.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "symforce-org";
+    repo = "symforce";
+    tag = "v${version}";
+    hash = "sha256-mEIszv14bHY/kCafIcXmG1h4sXQXTwVf5HhObDtm/SI=";
+  };
+
+  # A band-aid fix for their band-aid fix
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "FATAL_ERROR" "WARNING"
+  '';
+
+  build-system = [
+    setuptools
+    cmake
+    pip
+    setuptools-scm
+    git # TODO: Upstream patch that also catches FileNotFoundError when git not installed
+  ];
+  dependencies = [
+    argh
+    eigen
+    catch2_3
+  ];
+
+  meta = {
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 42a99e50f7e2..d778f32203d9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20498,6 +20498,8 @@ self: super: with self; {
 
   symfc = callPackage ../development/python-modules/symfc { };
 
+  symforce = callPackage ../development/python-modules/symforce { };
+
   sympy = callPackage ../development/python-modules/sympy { };
 
   symspellpy = callPackage ../development/python-modules/symspellpy { };
