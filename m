From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.help2man: fix build
Date: Sun, 26 Jan 2025 08:40:12 +0000
Message-ID: <376919.patch.5d3340a33f2b@nixpkgs.nixlore.dev>
In-Reply-To: <376919@nixpkgs.nixlore.dev>
References: <376919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376919/commits/5d3340a33f2b6488b9a89e6e271960f1b9dca130
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../help2man/0001-python-3.13.patch           | 43 +++++++++++++++++++
 .../python-modules/help2man/default.nix       | 20 ++++++---
 2 files changed, 57 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/help2man/0001-python-3.13.patch

diff --git a/pkgs/development/python-modules/help2man/0001-python-3.13.patch b/pkgs/development/python-modules/help2man/0001-python-3.13.patch
new file mode 100644
index 000000000000..5b39cc8b0379
--- /dev/null
+++ b/pkgs/development/python-modules/help2man/0001-python-3.13.patch
@@ -0,0 +1,43 @@
+From 7cfa16c53f981738fcd2b2bc81388980af7d55e0 Mon Sep 17 00:00:00 2001
+From: wxt <3264117476@qq.com>
+Date: Sun, 26 Jan 2025 16:25:59 +0800
+Subject: [PATCH] python 3.13
+
+---
+ tests/txt/options.txt | 17 +++++++----------
+ 1 file changed, 7 insertions(+), 10 deletions(-)
+
+diff --git a/tests/txt/options.txt b/tests/txt/options.txt
+index 6d61e4b..81fc3f1 100644
+--- a/tests/txt/options.txt
++++ b/tests/txt/options.txt
+@@ -8,19 +8,16 @@ options:
+   -V, --version         show program's version number and exit
+   --print-completion {bash,zsh,tcsh}
+                         print shell completion script
+-  -n NAME, --name NAME  description for the first paragraph, default: Name
+-  -s SECTION, --section SECTION
++  -n, --name NAME       description for the first paragraph, default: Name
++  -s, --section SECTION
+                         section number for manual page, default: 1
+-  -m MANUAL, --manual MANUAL
+-                        name of manual. default: User Commands
+-  -S SOURCE, --source SOURCE
+-                        source of program (FSF, Debian, ...). default:
+-  -p INFO_PAGE, --info-page INFO_PAGE
++  -m, --manual MANUAL   name of manual. default: User Commands
++  -S, --source SOURCE   source of program (FSF, Debian, ...). default:
++  -p, --info-page INFO_PAGE
+                         name of Texinfo manual, default:
+-  -i INCLUDE, --include INCLUDE
++  -i, --include INCLUDE
+                         include material from a file
+-  -o OUTPUT, --output OUTPUT
+-                        send output
++  -o, --output OUTPUT   send output
+   --template {man,markdown}
+                         built-in template name. default: man
+   --template-file TEMPLATE_FILE
+-- 
+2.47.1
+
diff --git a/pkgs/development/python-modules/help2man/default.nix b/pkgs/development/python-modules/help2man/default.nix
index df9398fcb265..1f3e318e31c4 100644
--- a/pkgs/development/python-modules/help2man/default.nix
+++ b/pkgs/development/python-modules/help2man/default.nix
@@ -20,28 +20,36 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Freed-Wu";
     repo = "help2man";
-    rev = version;
+    tag = version;
     hash = "sha256-BIDn+LQzBtDHUtFvIRL3NMXNouO3cMLibuYBoFtCUxI=";
   };
 
+  patches = lib.optionals (!pythonOlder "3.13") [
+    # https://github.com/Freed-Wu/help2man/issues/6
+    ./0001-python-3.13.patch
+  ];
+
+  build-system = [
+    setuptools-scm
+  ];
+
   nativeBuildInputs = [
     jinja2
-    setuptools-scm
     shtab
     tomli
   ];
 
-  propagatedBuildInputs = [ jinja2 ];
+  dependencies = [ jinja2 ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "help2man" ];
 
-  meta = with lib; {
+  meta = {
     description = "Convert --help and --version to man page";
     homepage = "https://github.com/Freed-Wu/help2man";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ natsukium ];
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ natsukium ];
     mainProgram = "help2man";
   };
 }
