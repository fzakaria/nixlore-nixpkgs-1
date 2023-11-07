From: "nikp123" <nikp123@e.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hdl_checker: init at 0.7.5-devel
Date: Tue, 07 Nov 2023 11:58:52 +0000
Message-ID: <266048.patch.1c4535060235@nixpkgs.nixlore.dev>
In-Reply-To: <266048@nixpkgs.nixlore.dev>
References: <266048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266048/commits/1c453506023516e2f47b6d0f52f6c4edeb6d41c9
X-GitHub-Login: nikp123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version tag is a development build from 'master' because the release tag
won't compile.
---
 .../language-servers/hdl_checker/default.nix  | 58 +++++++++++++++++++
 .../hdl_checker/remove_argparse_from_pip.diff | 12 ++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 72 insertions(+)
 create mode 100644 pkgs/development/tools/language-servers/hdl_checker/default.nix
 create mode 100644 pkgs/development/tools/language-servers/hdl_checker/remove_argparse_from_pip.diff

diff --git a/pkgs/development/tools/language-servers/hdl_checker/default.nix b/pkgs/development/tools/language-servers/hdl_checker/default.nix
new file mode 100644
index 000000000000..61331b579175
--- /dev/null
+++ b/pkgs/development/tools/language-servers/hdl_checker/default.nix
@@ -0,0 +1,58 @@
+{ lib
+, pkgs
+, python3Packages
+, fetchFromGitHub
+, fetchpatch
+, argparse
+}: let
+  pname = "hdl_checker";
+  # Version is a development commit because the release version
+  # won't compile on NixOS
+  version = "0.7.5-develop";
+in python3Packages.buildPythonPackage {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "suoto";
+    repo  = "hdl_checker";
+    rev   = "12983254962ca2d221d5e755726528aedeca27e2";
+    hash  = "sha256-2vvJEEjptKxfIc6bOiUXDh70wEdK4YppWXSPxeazE40=";
+  };
+
+  patches = [
+    (fetchpatch {
+      url = "https://patch-diff.githubusercontent.com/raw/suoto/hdl_checker/pull/101.patch";
+      hash = "sha256-cQ9RJt2H3yD19i9ya4vyC1IHuc/7gbl1c+5+GiJbtSA=";
+    })
+    ./remove_argparse_from_pip.diff
+  ];
+
+  propagatedBuildInputs = (with python3Packages; [
+    future
+    argcomplete
+    prettytable
+    waitress
+    pygls
+    bottle
+    six
+    tabulate
+    requests
+    mock
+
+    typing-extensions
+  ]) ++ [
+    argparse
+  ];
+
+  # Depends on 'unittest2' which is DEPRECATED AND BROKEN
+  # See: https://github.com/NixOS/nixpkgs/pull/203986
+  doCheck = false;
+
+  meta = with lib; {
+    description = "HDL code checker";
+    homepage    = "https://github.com/suoto/hdl_checker";
+    license     = licenses.gpl3Only;
+    maintainers = [ maintainers.nikp123 ];
+  };
+}
+
diff --git a/pkgs/development/tools/language-servers/hdl_checker/remove_argparse_from_pip.diff b/pkgs/development/tools/language-servers/hdl_checker/remove_argparse_from_pip.diff
new file mode 100644
index 000000000000..847187f10736
--- /dev/null
+++ b/pkgs/development/tools/language-servers/hdl_checker/remove_argparse_from_pip.diff
@@ -0,0 +1,12 @@
+diff --git a/setup.py b/setup.py
+index d7a37b3..491fcfe 100755
+--- a/setup.py
++++ b/setup.py
+@@ -52,7 +52,6 @@ setuptools.setup(
+     platforms                     = 'any',
+     packages                      = setuptools.find_packages(),
+     install_requires              = ['argcomplete',
+-                                     'argparse',
+                                      'backports.functools_lru_cache; python_version<"3.2"',
+                                      'bottle>=0.12.9',
+                                      'enum34>=1.1.6; python_version<"3.3"',
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5c8b181af351..4bca81e3f1b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18360,6 +18360,8 @@ with pkgs;
 
   gopls = callPackage ../development/tools/language-servers/gopls { };
 
+  hdl_checker = callPackage ../development/tools/language-servers/hdl_checker { };
+
   helm-ls = callPackage ../development/tools/language-servers/helm-ls { };
 
   javascript-typescript-langserver = callPackage ../development/tools/language-servers/javascript-typescript-langserver { };
