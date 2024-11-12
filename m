From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.picologging: init at 0.9.4
Date: Tue, 12 Nov 2024 12:47:22 +0000
Message-ID: <355414.patch.e0b119b80ffe@nixpkgs.nixlore.dev>
In-Reply-To: <355414@nixpkgs.nixlore.dev>
References: <355414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355414/commits/e0b119b80ffe6d7f3adab509ddd41c17908dd632
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/picologging/default.nix    | 56 +++++++++++++++++++
 .../python-modules/polyfactory/default.nix    |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/picologging/default.nix

diff --git a/pkgs/development/python-modules/picologging/default.nix b/pkgs/development/python-modules/picologging/default.nix
new file mode 100644
index 000000000000..80a96cb6161f
--- /dev/null
+++ b/pkgs/development/python-modules/picologging/default.nix
@@ -0,0 +1,56 @@
+{
+  buildPythonPackage,
+  lib,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  scikit-build,
+  cmake,
+  ninja,
+  python,
+  flaky,
+  hypothesis,
+}:
+
+buildPythonPackage rec {
+  pname = "picologging";
+  version = "0.9.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    # 0.9.4 only release on github
+    owner = "microsoft";
+    repo = "picologging";
+    rev = "refs/tags/${version}";
+    hash = "sha256-t75D7aNKAifzeCPwtyKp8LoiXtbbXspRFYnsI0gx+V4=";
+  };
+
+  build-system = [
+    setuptools
+    cmake
+    scikit-build
+    ninja
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    flaky
+    hypothesis
+  ];
+
+  pythonImportCheck = [ "picologging" ];
+
+  meta = {
+    homepage = "https://github.com/microsoft/picologging";
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ bot-wxt1221 ];
+    changelog = "https://github.com/microsoft/picologging/releases/tag/${version}";
+    description = "optimized logging library for Python";
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/polyfactory/default.nix b/pkgs/development/python-modules/polyfactory/default.nix
index ed1e9211ca97..8dbe673ba693 100644
--- a/pkgs/development/python-modules/polyfactory/default.nix
+++ b/pkgs/development/python-modules/polyfactory/default.nix
@@ -45,6 +45,8 @@ buildPythonPackage rec {
     pytest-asyncio
   ];
 
+  pythonImporeCheck = [ "polyfactory" ];
+
   meta = {
     homepage = "https://polyfactory.litestar.dev/";
     platforms = lib.platforms.unix;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e6c2fb5befc4..d4772b30efe1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10166,6 +10166,8 @@ self: super: with self; {
 
   picobox = callPackage ../development/python-modules/picobox { };
 
+  picologging = callPackage ../development/python-modules/picologging { };
+
   picos = callPackage ../development/python-modules/picos { };
 
   picosvg = callPackage ../development/python-modules/picosvg { };
