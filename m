From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] getmail6: 6.18.14 -> 6.19.00
Date: Thu, 06 Jun 2024 04:59:26 +0000
Message-ID: <317643.patch.69c89c5c6218@nixpkgs.nixlore.dev>
In-Reply-To: <317643@nixpkgs.nixlore.dev>
References: <317643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317643/commits/69c89c5c6218f4a27d40ed550000e8d20068fcc9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getmail6/getmail6/compare/refs/tags/v6.18.14...v6.19.00

Changelog: https://github.com/getmail6/getmail6/blob/refs/tags/v6.19.00/docs/CHANGELOG
---
 pkgs/by-name/ge/getmail6/package.nix       | 41 ++++++++++++++++++++++
 pkgs/tools/networking/getmail6/default.nix | 41 ----------------------
 pkgs/top-level/all-packages.nix            |  2 --
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/ge/getmail6/package.nix
 delete mode 100644 pkgs/tools/networking/getmail6/default.nix

diff --git a/pkgs/by-name/ge/getmail6/package.nix b/pkgs/by-name/ge/getmail6/package.nix
new file mode 100644
index 000000000000..575fd11f670f
--- /dev/null
+++ b/pkgs/by-name/ge/getmail6/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "getmail6";
+  version = "6.19.00";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "getmail6";
+    repo = "getmail6";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cAho0fAvxUoxKrvS7XJaKYGEGgtA8Xl6dOEtVtUvK10=";
+  };
+
+  build-system = with python3.pkgs; [
+    setuptools
+  ];
+
+  # needs a Docker setup
+  doCheck = false;
+
+  pythonImportsCheck = [ "getmailcore" ];
+
+  postPatch = ''
+    # getmail spends a lot of effort to build an absolute path for
+    # documentation installation; too bad it is counterproductive now
+    sed -e '/datadir or prefix,/d' -i setup.py
+    sed -e 's,/usr/bin/getmail,$(dirname $0)/getmail,' -i getmails
+  '';
+
+  meta = with lib; {
+    description = "A program for retrieving mail";
+    homepage = "https://getmail6.org";
+    changelog = "https://github.com/getmail6/getmail6/blob/${src.rev}/docs/CHANGELOG";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ abbe dotlambda ];
+  };
+}
diff --git a/pkgs/tools/networking/getmail6/default.nix b/pkgs/tools/networking/getmail6/default.nix
deleted file mode 100644
index 7f758527d1c9..000000000000
--- a/pkgs/tools/networking/getmail6/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "getmail6";
-  version = "6.18.14";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "getmail6";
-    repo = "getmail6";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-NcUGIddbIjwMyE/6fR8lqs90/chzqROQDftF/cNkxOs=";
-  };
-
-  nativeBuildInputs = with python3.pkgs; [
-    setuptools
-  ];
-
-  # needs a Docker setup
-  doCheck = false;
-
-  pythonImportsCheck = [ "getmailcore" ];
-
-  postPatch = ''
-    # getmail spends a lot of effort to build an absolute path for
-    # documentation installation; too bad it is counterproductive now
-    sed -e '/datadir or prefix,/d' -i setup.py
-    sed -e 's,/usr/bin/getmail,$(dirname $0)/getmail,' -i getmails
-  '';
-
-  meta = with lib; {
-    description = "A program for retrieving mail";
-    homepage = "https://getmail6.org";
-    changelog = "https://github.com/getmail6/getmail6/blob/${src.rev}/docs/CHANGELOG";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ abbe dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6b0155569910..12b34dbc157e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8252,8 +8252,6 @@ with pkgs;
 
   geteltorito = callPackage ../tools/misc/geteltorito { };
 
-  getmail6 = callPackage ../tools/networking/getmail6 { };
-
   getopt = callPackage ../tools/misc/getopt { };
 
   getoptions = callPackage ../tools/misc/getoptions { };
