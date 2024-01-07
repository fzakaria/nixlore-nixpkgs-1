From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.update-checker: rename from update_checker
Date: Sun, 07 Jan 2024 11:46:23 +0000
Message-ID: <279351.patch.85b774a543f2@nixpkgs.nixlore.dev>
In-Reply-To: <279351@nixpkgs.nixlore.dev>
References: <279351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279351/commits/85b774a543f2ab6ceb67e4e56fb1c974a2f124bf
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/praw/default.nix           |  4 +--
 .../python-modules/update-checker/default.nix | 26 +++++++++++++++++++
 .../python-modules/update_checker/default.nix | 25 ------------------
 .../tools/analysis/checkov/default.nix        |  2 +-
 pkgs/development/tools/circup/default.nix     |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 7 files changed, 32 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/development/python-modules/update-checker/default.nix
 delete mode 100644 pkgs/development/python-modules/update_checker/default.nix

diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
index 0243ef1bd1b4..09417a8d82b5 100644
--- a/pkgs/development/python-modules/praw/default.nix
+++ b/pkgs/development/python-modules/praw/default.nix
@@ -9,7 +9,7 @@
 , pytestCheckHook
 , pythonOlder
 , requests-toolbelt
-, update_checker
+, update-checker
 , websocket-client
 }:
 
@@ -30,7 +30,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     mock
     prawcore
-    update_checker
+    update-checker
     websocket-client
   ];
 
diff --git a/pkgs/development/python-modules/update-checker/default.nix b/pkgs/development/python-modules/update-checker/default.nix
new file mode 100644
index 000000000000..4a6056a99f7b
--- /dev/null
+++ b/pkgs/development/python-modules/update-checker/default.nix
@@ -0,0 +1,26 @@
+{ lib, buildPythonPackage, fetchPypi, requests, isPy27
+}:
+
+buildPythonPackage rec {
+  pname = "update-checker";
+  version = "0.18.0";
+  format = "setuptools";
+  disabled = isPy27;
+
+  src = fetchPypi {
+    pname = "update_checker";
+    inherit version;
+    sha256 = "6a2d45bb4ac585884a6b03f9eade9161cedd9e8111545141e9aa9058932acb13";
+  };
+
+  propagatedBuildInputs = [ requests ];
+
+  # requires network
+  doCheck = false;
+
+  meta = with lib; {
+    description = "A python module that will check for package updates";
+    homepage = "https://github.com/bboe/update_checker";
+    license = licenses.bsd2;
+  };
+}
diff --git a/pkgs/development/python-modules/update_checker/default.nix b/pkgs/development/python-modules/update_checker/default.nix
deleted file mode 100644
index d3bd5522d122..000000000000
--- a/pkgs/development/python-modules/update_checker/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, requests, isPy27
-}:
-
-buildPythonPackage rec {
-  pname = "update_checker";
-  version = "0.18.0";
-  format = "setuptools";
-  disabled = isPy27;
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "6a2d45bb4ac585884a6b03f9eade9161cedd9e8111545141e9aa9058932acb13";
-  };
-
-  propagatedBuildInputs = [ requests ];
-
-  # requires network
-  doCheck = false;
-
-  meta = with lib; {
-    description = "A python module that will check for package updates";
-    homepage = "https://github.com/bboe/update_checker";
-    license = licenses.bsd2;
-  };
-}
diff --git a/pkgs/development/tools/analysis/checkov/default.nix b/pkgs/development/tools/analysis/checkov/default.nix
index 650f58463823..497791ca961f 100644
--- a/pkgs/development/tools/analysis/checkov/default.nix
+++ b/pkgs/development/tools/analysis/checkov/default.nix
@@ -73,7 +73,7 @@ python3.pkgs.buildPythonApplication rec {
     termcolor
     tqdm
     typing-extensions
-    update_checker
+    update-checker
   ];
 
   nativeCheckInputs = with python3.pkgs; [
diff --git a/pkgs/development/tools/circup/default.nix b/pkgs/development/tools/circup/default.nix
index f96010662914..a22f2ee23663 100644
--- a/pkgs/development/tools/circup/default.nix
+++ b/pkgs/development/tools/circup/default.nix
@@ -33,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     requests
     semver
     setuptools
-    update_checker
+    update-checker
   ];
 
   nativeCheckInputs = with python3.pkgs; [
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 55637f24f480..75478ef8a06d 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -465,6 +465,7 @@ mapAliases ({
   types-paramiko = throw "types-paramiko has been removed because it was unused."; # added 2022-05-30
   ukrainealarm = throw "ukrainealarm has been removed, as it has been replaced as a home-assistant dependency by uasiren."; # added 2024-01-05
   unittest2 = throw "unittest2 has been removed as it's a backport of unittest that's unmaintained and not needed beyond Python 3.4."; # added 2022-12-01
+  update_checker = update-checker; # added 2024-01-07
   uproot3 = throw "uproot3 has been removed, use uproot instead"; # added 2022-12-13
   uproot3-methods = throw "uproot3-methods has been removed"; # added 2022-12-13
   validictory = throw "validictory has been removed, since it abandoned"; # added 2023-07-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6036bfd2fd3d..dc0bbf725d3a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15607,7 +15607,7 @@ self: super: with self; {
 
   upcloud-api = callPackage ../development/python-modules/upcloud-api { };
 
-  update_checker = callPackage ../development/python-modules/update_checker { };
+  update-checker = callPackage ../development/python-modules/update-checker { };
 
   update-copyright = callPackage ../development/python-modules/update-copyright { };
 
