From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.htmlgen: init at 2.0.0
Date: Wed, 19 Feb 2025 14:50:13 +0000
Message-ID: <383403.patch.940a26d96a01@nixpkgs.nixlore.dev>
In-Reply-To: <383403@nixpkgs.nixlore.dev>
References: <383403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383403/commits/940a26d96a0171a2b6638cae23aa595d86aed102
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/htmlgen/default.nix        | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/htmlgen/default.nix

diff --git a/pkgs/development/python-modules/htmlgen/default.nix b/pkgs/development/python-modules/htmlgen/default.nix
new file mode 100644
index 000000000000..6dbb101b552e
--- /dev/null
+++ b/pkgs/development/python-modules/htmlgen/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  asserts,
+  mypy,
+}:
+
+buildPythonPackage rec {
+  pname = "htmlgen";
+  version = "2.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "srittau";
+    repo = "python-htmlgen";
+    tag = "v${version}";
+    hash = "sha256-RmJKaaTB+xvsJ+9jM21ZUNVTlr7ebPW785A8OXrpDoY=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    mypy
+  ];
+
+  nativeCheckInputs = [
+    asserts
+  ];
+  # From some reason, using unittestCheckHook doesn't work, and the list of
+  # test files have to be used explicitly, and also without the `discover`
+  # argument.
+  checkPhase = ''
+    runHook preCheck
+
+    python -m unittest test_htmlgen/*.py
+
+    runHook postCheck
+  '';
+
+  pythonImportsCheck = [
+    "htmlgen"
+  ];
+
+  meta = {
+    description = "Python HTML 5 Generator";
+    homepage = "https://github.com/srittau/python-htmlgen";
+    changelog = "https://github.com/srittau/python-htmlgen/blob/v${version}/NEWS.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e1975ab7324..eb0631c30041 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6062,6 +6062,8 @@ self: super: with self; {
 
   htmldate = callPackage ../development/python-modules/htmldate { };
 
+  htmlgen = callPackage ../development/python-modules/htmlgen { };
+
   htmllistparse = callPackage ../development/python-modules/htmllistparse { };
 
   htmlmin = callPackage ../development/python-modules/htmlmin { };
