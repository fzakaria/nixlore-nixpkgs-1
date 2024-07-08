From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python311Packages.domdf-python-tools: init at 3.8.0.post2
Date: Mon, 08 Jul 2024 11:31:07 +0000
Message-ID: <325516.patch.ea4547e632b4@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/ea4547e632b4fea829c0ba6f812d56516cf92ce5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../domdf-python-tools/default.nix            | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/domdf-python-tools/default.nix

diff --git a/pkgs/development/python-modules/domdf-python-tools/default.nix b/pkgs/development/python-modules/domdf-python-tools/default.nix
new file mode 100644
index 000000000000..81ca507718c2
--- /dev/null
+++ b/pkgs/development/python-modules/domdf-python-tools/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromGitHub
+, setuptools
+, natsort
+, typing-extensions
+, pytz
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "domdf-python-tools";
+  version = "3.8.0.post2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.6";
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "domdf_python_tools";
+    rev = "v${version}";
+    hash = "sha256-dghuxm7PCX7f2DAMH0SB5znbqKVD/I+GSWqrEeS6bRM=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  dependencies = [
+    natsort
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    all = lib.flatten (lib.attrValues (lib.filterAttrs (n: v: n != "all") passthru.optional-dependencies));
+    dates = [
+      pytz
+    ];
+  };
+
+  pythonImportsCheck = [ "domdf_python_tools" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Helpful functions for Python";
+    homepage = "https://github.com/domdfcoding/domdf_python_tools";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b030a14a79b4..34b8b18ae152 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3444,6 +3444,8 @@ self: super: with self; {
 
   dokuwiki = callPackage ../development/python-modules/dokuwiki { };
 
+  domdf-python-tools = callPackage ../development/python-modules/domdf-python-tools { };
+
   domeneshop = callPackage ../development/python-modules/domeneshop { };
 
   dominate = callPackage ../development/python-modules/dominate { };
