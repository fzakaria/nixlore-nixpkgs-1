From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fontforge: add an initial value for sys.path inside fontforge, rather than using a wrapper
Date: Sun, 05 Jan 2025 01:22:32 +0000
Message-ID: <371027.patch.bde021ab43f3@nixpkgs.nixlore.dev>
In-Reply-To: <371027@nixpkgs.nixlore.dev>
References: <371027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371027/commits/bde021ab43f31f51df27a05cd889bb2b515ac8c2
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a wrapper causes build failures on Darwin for some derivations like `dejavu-fonts`, and we don't need to do it.
---
 pkgs/by-name/fo/fontforge/package.nix         | 10 ++++-----
 .../fo/fontforge/set-python-sys-path.patch    | 21 +++++++++++++++++++
 2 files changed, 25 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/fo/fontforge/set-python-sys-path.patch

diff --git a/pkgs/by-name/fo/fontforge/package.nix b/pkgs/by-name/fo/fontforge/package.nix
index e97e64208d03..efe02f87dfcb 100644
--- a/pkgs/by-name/fo/fontforge/package.nix
+++ b/pkgs/by-name/fo/fontforge/package.nix
@@ -3,10 +3,10 @@
   fetchFromGitHub,
   lib,
   fetchpatch,
+  replaceVars,
   cmake,
   uthash,
   pkg-config,
-  makeWrapper,
   python3,
   freetype,
   zlib,
@@ -74,6 +74,9 @@ stdenv.mkDerivation rec {
       url = "https://github.com/fontforge/fontforge/commit/2f2ba54c15c5565acbde04eb6608868cbc871e01.patch";
       hash = "sha256-qF4DqFpiZDbULi9+POPM73HF6pEot8BAFSVaVCNQrMU=";
     })
+
+    # Provide a Nix-controlled location for the initial `sys.path` entry.
+    (replaceVars ./set-python-sys-path.patch { python = "${py}/${py.sitePackages}"; })
   ];
 
   # use $SOURCE_DATE_EPOCH instead of non-deterministic timestamps
@@ -91,7 +94,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     cmake
-    makeWrapper
   ];
 
   buildInputs =
@@ -131,10 +133,6 @@ stdenv.mkDerivation rec {
     export SOURCE_DATE_EPOCH=$(date -d ${version} +%s)
   '';
 
-  postInstall = lib.optionalString withPython ''
-    wrapProgram $out/bin/fontforge --suffix PYTHONPATH : "${py}/${py.sitePackages}"
-  '';
-
   meta = {
     description = "Font editor";
     homepage = "https://fontforge.github.io";
diff --git a/pkgs/by-name/fo/fontforge/set-python-sys-path.patch b/pkgs/by-name/fo/fontforge/set-python-sys-path.patch
new file mode 100644
index 000000000000..22b7057e9ac3
--- /dev/null
+++ b/pkgs/by-name/fo/fontforge/set-python-sys-path.patch
@@ -0,0 +1,21 @@
+Author: Philip Taron <philip.taron@gmail.com>
+Date:   Sat Jan 4 12:22:38 2025 -0800
+
+    fontforge: add an initial value for `sys.path`
+
+diff --git a/fontforge/python.c b/fontforge/python.c
+index e18d77d43..2e312eeb4 100644
+--- a/fontforge/python.c
++++ b/fontforge/python.c
+@@ -19576,6 +19576,11 @@ void FontForge_InitializeEmbeddedPython(void) {
+     PyStatus status;
+     PyConfig_InitPythonConfig(&config);
+ 
++    status = PyConfig_SetBytesString(&config, &config.pythonpath_env, "@python@");
++    if (PyStatus_Exception(status)) {
++        fprintf(stderr, "Failed to set the Python search path: %s\n", status.err_msg);
++    }
++
+     status = PyConfig_SetBytesString(&config, &config.program_name,
+                                      "fontforge");
+     if (PyStatus_Exception(status)) {
