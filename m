From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] python311Packages.consolekit: init at 1.7.0
Date: Mon, 08 Jul 2024 11:31:15 +0000
Message-ID: <325516.patch.9201a5422886@nixpkgs.nixlore.dev>
In-Reply-To: <325516@nixpkgs.nixlore.dev>
References: <325516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325516/commits/9201a5422886eaeaaed50d1937fd1a3739c46a54
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/consolekit/default.nix     | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/consolekit/default.nix

diff --git a/pkgs/development/python-modules/consolekit/default.nix b/pkgs/development/python-modules/consolekit/default.nix
new file mode 100644
index 000000000000..913126c42836
--- /dev/null
+++ b/pkgs/development/python-modules/consolekit/default.nix
@@ -0,0 +1,59 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, flit-core
+, click
+, deprecation-alias
+, domdf-python-tools
+, mistletoe
+, typing-extensions
+, psutil
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "consolekit";
+  version = "1.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "domdfcoding";
+    repo = "consolekit";
+    rev = "v${version}";
+    hash = "sha256-vc8W3tf2jo8hhfnrmj0eKv8MuDCJcp2Dnz4dMyxRF8M=";
+  };
+
+  nativeBuildInputs = [
+    flit-core
+  ];
+
+  propagatedBuildInputs = [
+    click
+    deprecation-alias
+    domdf-python-tools
+    mistletoe
+    typing-extensions
+  ];
+
+  passthru.optional-dependencies = {
+    terminals = [
+      psutil
+    ];
+  };
+
+  pythonImportsCheck = [ "consolekit" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # requires coincidence which hasn't been packaged yet
+  doCheck = false;
+
+  meta = {
+    description = "Additional utilities for click";
+    homepage = "https://github.com/domdfcoding/consolekit";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c3ebd6c092f..b23afb1aea58 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2401,6 +2401,8 @@ self: super: with self; {
 
   cons = callPackage ../development/python-modules/cons { };
 
+  consolekit = callPackage ../development/python-modules/consolekit { };
+
   consonance = callPackage ../development/python-modules/consonance { };
 
   constantly = callPackage ../development/python-modules/constantly { };
