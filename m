From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.mac-alias: rename from mac_alias
Date: Sun, 07 Jan 2024 10:59:57 +0000
Message-ID: <279332.patch.3985a7581c0f@nixpkgs.nixlore.dev>
In-Reply-To: <279332@nixpkgs.nixlore.dev>
References: <279332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279332/commits/3985a7581c0f59b5504dbb40f1b851b1e38589aa
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ds-store/default.nix       |  4 +-
 .../python-modules/mac-alias/default.nix      | 40 +++++++++++++++++++
 .../python-modules/mac_alias/default.nix      | 40 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 44 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/python-modules/mac-alias/default.nix
 delete mode 100644 pkgs/development/python-modules/mac_alias/default.nix

diff --git a/pkgs/development/python-modules/ds-store/default.nix b/pkgs/development/python-modules/ds-store/default.nix
index 47d58964f475..6436fc478add 100644
--- a/pkgs/development/python-modules/ds-store/default.nix
+++ b/pkgs/development/python-modules/ds-store/default.nix
@@ -1,7 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
-, mac_alias
+, mac-alias
 , pytestCheckHook
 , pythonOlder
 , setuptools
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
-    mac_alias
+    mac-alias
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/mac-alias/default.nix b/pkgs/development/python-modules/mac-alias/default.nix
new file mode 100644
index 000000000000..159dfa1d89ad
--- /dev/null
+++ b/pkgs/development/python-modules/mac-alias/default.nix
@@ -0,0 +1,40 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "mac-alias";
+  version = "2.2.2";
+  format = "pyproject";
+
+  src = fetchPypi {
+    pname = "mac_alias";
+    inherit version;
+    hash = "sha256-yZxyjrUS6VXBHxpiA6D/qIg7JlSeiv5ogEAxql2oVrc=";
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  # pypi package does not include tests;
+  # tests anyway require admin privileges to succeed
+  doCheck = false;
+  pythonImportsCheck = [ "mac_alias" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/al45tair/mac_alias";
+    description = "Generate or read binary Alias and Bookmark records from Python code";
+    longDescription = ''
+      mac_alias lets you generate or read binary Alias and Bookmark records from Python code.
+
+      While it is written in pure Python, some OS X specific code is required
+      to generate a proper Alias or Bookmark record for a given file,
+      so this module currently is not portable to other platforms.
+    '';
+    license = licenses.mit;
+    maintainers = with maintainers; [ siriobalmelli ];
+  };
+}
diff --git a/pkgs/development/python-modules/mac_alias/default.nix b/pkgs/development/python-modules/mac_alias/default.nix
deleted file mode 100644
index 159dfa1d89ad..000000000000
--- a/pkgs/development/python-modules/mac_alias/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-}:
-
-buildPythonPackage rec {
-  pname = "mac-alias";
-  version = "2.2.2";
-  format = "pyproject";
-
-  src = fetchPypi {
-    pname = "mac_alias";
-    inherit version;
-    hash = "sha256-yZxyjrUS6VXBHxpiA6D/qIg7JlSeiv5ogEAxql2oVrc=";
-  };
-
-  nativeBuildInputs = [
-    setuptools
-  ];
-
-  # pypi package does not include tests;
-  # tests anyway require admin privileges to succeed
-  doCheck = false;
-  pythonImportsCheck = [ "mac_alias" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/al45tair/mac_alias";
-    description = "Generate or read binary Alias and Bookmark records from Python code";
-    longDescription = ''
-      mac_alias lets you generate or read binary Alias and Bookmark records from Python code.
-
-      While it is written in pure Python, some OS X specific code is required
-      to generate a proper Alias or Bookmark record for a given file,
-      so this module currently is not portable to other platforms.
-    '';
-    license = licenses.mit;
-    maintainers = with maintainers; [ siriobalmelli ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 55637f24f480..23a5efe6dec0 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -248,6 +248,7 @@ mapAliases ({
   Markups = markups; # added 2022-02-14
   markdownsuperscript = throw "markdownsuperscript is unmaintained, use pymdown-extensions"; # added 2023-06-10
   mask-rcnn = throw "mask-rcnn has been removed as it is unmaintained and its dependency imgaug no longer builds"; # added 2023-07-10
+  mac_alias = mac-alias; # added 2024-01-07
   MDP = mdp; # added 2023-02-19
   MechanicalSoup = mechanicalsoup; # added 2021-06-01
   memcached = python-memcached; # added 2022-05-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6036bfd2fd3d..46d9d5aee652 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6670,7 +6670,7 @@ self: super: with self; {
 
   m3u8 = callPackage ../development/python-modules/m3u8 { };
 
-  mac_alias = callPackage ../development/python-modules/mac_alias { };
+  mac-alias = callPackage ../development/python-modules/mac-alias { };
 
   mac-vendor-lookup = callPackage ../development/python-modules/mac-vendor-lookup { };
 
