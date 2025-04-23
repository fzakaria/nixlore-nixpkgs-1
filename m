From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymonocypher: init at 4.0.2.5
Date: Wed, 23 Apr 2025 08:33:08 +0000
Message-ID: <401063.patch.443f59e780fc@nixpkgs.nixlore.dev>
In-Reply-To: <401063@nixpkgs.nixlore.dev>
References: <401063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401063/commits/443f59e780fc6a3a93a2fe48baad7edc25d122a6
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymonocypher/default.nix   | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pymonocypher/default.nix

diff --git a/pkgs/development/python-modules/pymonocypher/default.nix b/pkgs/development/python-modules/pymonocypher/default.nix
new file mode 100644
index 000000000000..cc7e7f6674b3
--- /dev/null
+++ b/pkgs/development/python-modules/pymonocypher/default.nix
@@ -0,0 +1,49 @@
+{
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  lib,
+  monocypher,
+  numpy,
+  setuptools,
+  unittestCheckHook,
+}:
+let
+  version = "4.0.2.5";
+in
+buildPythonPackage {
+  pname = "pymonocypher";
+  inherit version;
+
+  pyproject = true;
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  src = fetchFromGitHub {
+    owner = "jetperch";
+    repo = "pymonocypher";
+    rev = "v${version}";
+    hash = "sha256-3vnF2MnrjI7pRiOTjPZ0D8tDojfdGJ2kSlLqF7Kkp5Y=";
+  };
+
+  buildInputs = [ monocypher ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "monocypher" ];
+
+  nativeCheckInputs = [ unittestCheckHook ];
+  checkInputs = [ numpy ];
+
+  meta = with lib; {
+    description = "Python bindings for Monocypher crypto library";
+    homepage = "https://github.com/jetperch/pymonocypher";
+    license = [
+      licenses.bsd2
+      licenses.cc0
+    ];
+    maintainers = with maintainers; [ mightyiam ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 23bce3243eca..0e2d7c4f6a52 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12708,6 +12708,8 @@ self: super: with self; {
 
   pymongo-inmemory = callPackage ../development/python-modules/pymongo-inmemory { };
 
+  pymonocypher = callPackage ../development/python-modules/pymonocypher { };
+
   pymoo = callPackage ../development/python-modules/pymoo { };
 
   pymorphy2 = callPackage ../development/python-modules/pymorphy2 { };
