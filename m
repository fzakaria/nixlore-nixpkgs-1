From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/76] python311Packages.mkdocs-minify-plugin: rename from mkdocs-minify
Date: Mon, 27 Nov 2023 18:26:46 +0000
Message-ID: <270457.patch.e260f6a8cbbd@nixpkgs.nixlore.dev>
In-Reply-To: <270457@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457/commits/e260f6a8cbbd42075a877d10afe33e6eeb20888c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mkdocs-minify-plugin/default.nix          | 45 +++++++++++++++++++
 .../python-modules/mkdocs-minify/default.nix  | 45 -------------------
 pkgs/tools/misc/ntfy-sh/default.nix           |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 48 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/development/python-modules/mkdocs-minify-plugin/default.nix
 delete mode 100644 pkgs/development/python-modules/mkdocs-minify/default.nix

diff --git a/pkgs/development/python-modules/mkdocs-minify-plugin/default.nix b/pkgs/development/python-modules/mkdocs-minify-plugin/default.nix
new file mode 100644
index 000000000000..e1e88df70c9c
--- /dev/null
+++ b/pkgs/development/python-modules/mkdocs-minify-plugin/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, mkdocs
+, csscompressor
+, htmlmin
+, jsmin
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  pname = "mkdocs-minify-plugin";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "byrnereese";
+    repo = "mkdocs-minify-plugin";
+    rev = "refs/tags/${version}";
+    hash = "sha256-LDCAWKVbFsa6Y/tmY2Zne4nOtxe4KvNplZuWxg4e4L8=";
+  };
+
+  propagatedBuildInputs = [
+    csscompressor
+    htmlmin
+    jsmin
+    mkdocs
+  ];
+
+  nativeCheckInputs = [
+    mkdocs
+    pytestCheckHook
+  ];
+
+  # Some tests fail with an assertion error failure
+  doCheck = false;
+
+  pythonImportsCheck = [ "mkdocs" ];
+
+  meta = with lib; {
+    description = "A mkdocs plugin to minify the HTML of a page before it is written to disk.";
+    homepage = "https://github.com/byrnereese/mkdocs-minify-plugin";
+    license = licenses.mit;
+    maintainers = with maintainers; [ tfc ];
+  };
+}
diff --git a/pkgs/development/python-modules/mkdocs-minify/default.nix b/pkgs/development/python-modules/mkdocs-minify/default.nix
deleted file mode 100644
index 631f881908c3..000000000000
--- a/pkgs/development/python-modules/mkdocs-minify/default.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, mkdocs
-, csscompressor
-, htmlmin
-, jsmin
-, pytestCheckHook
-}:
-
-buildPythonPackage rec {
-  pname = "mkdocs-minify";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "byrnereese";
-    repo = "${pname}-plugin";
-    rev = "refs/tags/${version}";
-    hash = "sha256-LDCAWKVbFsa6Y/tmY2Zne4nOtxe4KvNplZuWxg4e4L8=";
-  };
-
-  propagatedBuildInputs = [
-    csscompressor
-    htmlmin
-    jsmin
-    mkdocs
-  ];
-
-  nativeCheckInputs = [
-    mkdocs
-    pytestCheckHook
-  ];
-
-  # Some tests fail with an assertion error failure
-  doCheck = false;
-
-  pythonImportsCheck = [ "mkdocs" ];
-
-  meta = with lib; {
-    description = "A mkdocs plugin to minify the HTML of a page before it is written to disk.";
-    homepage = "https://github.com/byrnereese/mkdocs-minify-plugin";
-    license = licenses.mit;
-    maintainers = with maintainers; [ tfc ];
-  };
-}
diff --git a/pkgs/tools/misc/ntfy-sh/default.nix b/pkgs/tools/misc/ntfy-sh/default.nix
index 2ee18cb3da1c..1bfde93c39e5 100644
--- a/pkgs/tools/misc/ntfy-sh/default.nix
+++ b/pkgs/tools/misc/ntfy-sh/default.nix
@@ -42,7 +42,7 @@ buildGoModule rec {
     mkdocs
     python3
     python3Packages.mkdocs-material
-    python3Packages.mkdocs-minify
+    python3Packages.mkdocs-minify-plugin
     python3Packages.mkdocs-simple-hooks
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index ccac3710dcd9..28fda922157f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -244,6 +244,7 @@ mapAliases ({
   memory_profiler = memory-profiler; # added 2023-10-09
   mistune_0_8 = throw "mistune_0_8 was removed because it was outdated and insecure"; # added 2022-08-12
   mistune_2_0 = mistune; # added 2022-08-12
+  mkdocs-minify = mkdocs-minify-plugin; # added 2023-11-28
   mox = throw "mox was removed because it is unmaintained"; # added 2023-02-21
   mrkd = throw "mrkd has been promoted to a top-level attribute"; # added 2023-08-01
   multi_key_dict = multi-key-dict; # added 2023-11-05
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 719fd36d8cbc..6796b5bc6b91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6960,7 +6960,7 @@ self: super: with self; {
   mkdocs-macros = callPackage ../development/python-modules/mkdocs-macros { };
   mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };
   mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix { };
-  mkdocs-minify = callPackage ../development/python-modules/mkdocs-minify { };
+  mkdocs-minify-plugin = callPackage ../development/python-modules/mkdocs-minify-plugin { };
   mkdocs-redirects = callPackage ../development/python-modules/mkdocs-redirects { };
   mkdocs-simple-hooks = callPackage ../development/python-modules/mkdocs-simple-hooks { };
   mkdocs-swagger-ui-tag = callPackage ../development/python-modules/mkdocs-swagger-ui-tag { };
