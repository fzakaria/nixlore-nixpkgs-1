From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bugzilla: renamed into python-bugzilla
Date: Wed, 16 Oct 2024 21:11:32 +0000
Message-ID: <349141.patch.2dc3caa083b7@nixpkgs.nixlore.dev>
In-Reply-To: <349141@nixpkgs.nixlore.dev>
References: <349141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349141/commits/2dc3caa083b72b3f5d2fea1a08e3460eb96989d4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bugwarrior/default.nix     |  4 +-
 .../python-modules/bugzilla/default.nix       | 46 -------------------
 .../python-bugzilla/default.nix               | 46 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 51 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bugzilla/default.nix
 create mode 100644 pkgs/development/python-modules/python-bugzilla/default.nix

diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index ada42fb4b4e3..6510ce721f6c 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -7,7 +7,7 @@
   twiggy,
   requests,
   offtrac,
-  bugzilla,
+  python-bugzilla,
   taskw,
   python-dateutil,
   pytz,
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     twiggy
     requests
     offtrac
-    bugzilla
+    python-bugzilla
     taskw
     python-dateutil
     pytz
diff --git a/pkgs/development/python-modules/bugzilla/default.nix b/pkgs/development/python-modules/bugzilla/default.nix
deleted file mode 100644
index e45c15cdba0d..000000000000
--- a/pkgs/development/python-modules/bugzilla/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-  requests,
-  responses,
-  pytestCheckHook,
-  glibcLocalesUtf8,
-}:
-
-buildPythonPackage rec {
-  pname = "bugzilla";
-  version = "3.3.0";
-  pyproject = true;
-
-  src = fetchPypi {
-    pname = "python_${pname}";
-    inherit version;
-    hash = "sha256-4YIgFx4DPrO6YAxNE5NZ0BqhrOwdrrxDCJEORQdj3kc=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ requests ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    glibcLocalesUtf8
-    responses
-  ];
-
-  preCheck = ''
-    mkdir -p check-phase
-    export HOME=$(pwd)/check-phase
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/python-bugzilla/python-bugzilla";
-    description = "Bugzilla XMLRPC access module";
-    mainProgram = "bugzilla";
-    license = licenses.gpl2Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [ pierron ];
-  };
-}
diff --git a/pkgs/development/python-modules/python-bugzilla/default.nix b/pkgs/development/python-modules/python-bugzilla/default.nix
new file mode 100644
index 000000000000..1aa40b81c0fb
--- /dev/null
+++ b/pkgs/development/python-modules/python-bugzilla/default.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+  responses,
+  pytestCheckHook,
+  glibcLocalesUtf8,
+}:
+
+buildPythonPackage rec {
+  pname = "python-bugzilla";
+  version = "3.3.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "python_bugzilla";
+    inherit version;
+    hash = "sha256-4YIgFx4DPrO6YAxNE5NZ0BqhrOwdrrxDCJEORQdj3kc=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    glibcLocalesUtf8
+    responses
+  ];
+
+  preCheck = ''
+    mkdir -p check-phase
+    export HOME=$(pwd)/check-phase
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/python-bugzilla/python-bugzilla";
+    description = "Bugzilla XMLRPC access module";
+    mainProgram = "bugzilla";
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ pierron ];
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 322711518c5b..fe7dabf24846 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -85,6 +85,7 @@ mapAliases ({
   boto = throw "boto was removed as it is deprecated upstream, had not been updated since 2018, and failed to build; please use boto3 and botocore"; # Added 2024-09-22
   bsblan = python-bsblan; # added 2022-11-04
   btchip = btchip-python; # added 2023-03-03
+  bugzilla = python-bugzilla; # added 2024-10-17
   buildbot = throw "use pkgs.buildbot instead"; # added 2022-04-07
   buildbot-ui = throw "use pkgs.buildbot-ui instead"; # added 2022-04-07
   buildbot-full = throw "use pkgs.buildbot-full instead"; # added 2022-04-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bf85502d987a..f9459619033f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1902,8 +1902,6 @@ self: super: with self; {
 
   bugz = callPackage ../development/python-modules/bugz { };
 
-  bugzilla = callPackage ../development/python-modules/bugzilla { };
-
   buienradar = callPackage ../development/python-modules/buienradar { };
 
   build = callPackage ../development/python-modules/build { };
@@ -9135,6 +9133,8 @@ self: super: with self; {
 
   plugp100 = callPackage ../development/python-modules/plugp100 {};
 
+  python-bugzilla = callPackage ../development/python-modules/python-bugzilla { };
+
   python-hcl2 = callPackage ../development/python-modules/python-hcl2 { };
 
   python-ndn = callPackage ../development/python-modules/python-ndn { };
