From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gam: fix broken build
Date: Sun, 25 Feb 2024 16:36:31 +0000
Message-ID: <291387.patch.56d024e7af1a@nixpkgs.nixlore.dev>
In-Reply-To: <291387@nixpkgs.nixlore.dev>
References: <291387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291387/commits/56d024e7af1a29fefc4903c49b1741ef4bbc7dd0
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduced in #293471
---
 pkgs/tools/admin/gam/default.nix              | 25 +++++++++++++------
 .../admin/gam/signal_files_as_env_vars.patch  | 15 +++++------
 2 files changed, 25 insertions(+), 15 deletions(-)

diff --git a/pkgs/tools/admin/gam/default.nix b/pkgs/tools/admin/gam/default.nix
index 5847bcf00d51..730be37909dc 100644
--- a/pkgs/tools/admin/gam/default.nix
+++ b/pkgs/tools/admin/gam/default.nix
@@ -1,6 +1,8 @@
 { lib
 , fetchFromGitHub
 , python3
+, cacert
+, nix-update-script
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -10,15 +12,19 @@ python3.pkgs.buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "GAM-team";
-    repo = "GAM";
-    rev = "refs/tags/v${version}";
+    repo = "gam";
+    rev = "v${version}";
     sha256 = "sha256-AIaPzYavbBlJyi9arZN8HTmUXM7Tef0SIfE07PmV9Oo=";
   };
 
-  sourceRoot = "${src.name}/src";
+  sourceRoot = "source/src";
+
+  patches = [
+    # Also disables update check
+    ./signal_files_as_env_vars.patch
+  ];
 
   propagatedBuildInputs = with python3.pkgs; [
-    chardet
     cryptography
     distro
     filelock
@@ -26,7 +32,6 @@ python3.pkgs.buildPythonApplication rec {
     google-auth
     google-auth-oauthlib
     httplib2
-    lxml
     passlib
     pathvalidate
     python-dateutil
@@ -40,7 +45,8 @@ python3.pkgs.buildPythonApplication rec {
   # at build time and then single quotes the vars in the wrapper, thus they
   # wouldn't get expanded. But using --run allows setting default vars that are
   # evaluated on run and not during build time.
-   makeWrapperArgs = [
+  makeWrapperArgs = [
+    ''--set-default GAM_CA_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt"''
     ''--run 'export GAMUSERCONFIGDIR="''${XDG_CONFIG_HOME:-$HOME/.config}/gam"' ''
     ''--run 'export GAMSITECONFIGDIR="''${XDG_CONFIG_HOME:-$HOME/.config}/gam"' ''
     ''--run 'export GAMCACHEDIR="''${XDG_CACHE_HOME:-$HOME/.cache}/gam"' ''
@@ -51,8 +57,8 @@ python3.pkgs.buildPythonApplication rec {
     runHook preInstall
     mkdir -p $out/bin
     cp gam.py $out/bin/gam
-    mkdir -p $out/${python3.sitePackages}
-    cp -r gam $out/${python3.sitePackages}
+    mkdir -p $out/lib/${python3.libPrefix}/site-packages
+    cp -r gam $out/lib/${python3.libPrefix}/site-packages
     runHook postInstall
   '';
 
@@ -62,12 +68,15 @@ python3.pkgs.buildPythonApplication rec {
     runHook postCheck
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Command line management for Google Workspace";
     homepage = "https://github.com/GAM-team/GAM/wiki";
     changelog = "https://github.com/GAM-team/GAM/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ thanegill ];
+    mainProgram = "gam";
   };
 
 }
diff --git a/pkgs/tools/admin/gam/signal_files_as_env_vars.patch b/pkgs/tools/admin/gam/signal_files_as_env_vars.patch
index 640a416d8a3a..d402868d046e 100644
--- a/pkgs/tools/admin/gam/signal_files_as_env_vars.patch
+++ b/pkgs/tools/admin/gam/signal_files_as_env_vars.patch
@@ -1,8 +1,8 @@
 diff --git a/gam/__init__.py b/gam/__init__.py
-index 1c187ce..b2de793 100755
+index 8a306116..7badab5f 100755
 --- a/gam/__init__.py
 +++ b/gam/__init__.py
-@@ -549,22 +549,16 @@ def SetGlobalVariables():
+@@ -551,25 +551,20 @@ def SetGlobalVariables():
      _getOldEnvVar(GC_TLS_MIN_VERSION, 'GAM_TLS_MIN_VERSION')
      _getOldEnvVar(GC_TLS_MAX_VERSION, 'GAM_TLS_MAX_VERSION')
      _getOldEnvVar(GC_CA_FILE, 'GAM_CA_FILE')
@@ -10,13 +10,16 @@ index 1c187ce..b2de793 100755
 -                      'debug.gam',
 -                      filePresentValue=4,
 -                      fileAbsentValue=0)
+-    _getOldSignalFile(GC_LOW_MEMORY, 'lowmemory.txt')
 -    _getOldSignalFile(GC_NO_BROWSER, 'nobrowser.txt')
 -    _getOldSignalFile(GC_NO_TDEMAIL, 'notdemail.txt')
--    _getOldSignalFile(GC_OAUTH_BROWSER, 'oauthbrowser.txt')
 +    _getOldEnvVar(GC_DEBUG_LEVEL, 'GAM_DEBUG')
++    _getOldEnvVar(GC_LOW_MEMORY, 'GAM_LOW_MEMORT')
 +    _getOldEnvVar(GC_NO_BROWSER, 'GAM_NO_BROWSER')
 +    _getOldEnvVar(GC_NO_TDEMAIL, 'GAM_NO_TDEMAIL')
-+    _getOldEnvVar(GC_OAUTH_BROWSER, 'GAM_OAUTH_BROWSER')
+     # oauthbrowser.txt is deprecated as we now always
+     # use the localhost flow.
+     #_getOldSignalFile(GC_OAUTH_BROWSER, 'oauthbrowser.txt')
      #  _getOldSignalFile(GC_NO_CACHE, u'nocache.txt')
      #  _getOldSignalFile(GC_CACHE_DISCOVERY_ONLY, u'allcache.txt', filePresentValue=False, fileAbsentValue=True)
 -    _getOldSignalFile(GC_NO_CACHE,
@@ -30,9 +33,7 @@ index 1c187ce..b2de793 100755
 +    _getOldEnvVar(GC_NO_SHORT_URLS, 'GAM_NO_SHORT_URLS')
 +    GC_Defaults[GC_NO_UPDATE_CHECK] = True
 +    _getOldEnvVar(GC_ENABLE_DASA, FN_ENABLEDASA_TXT)
++
      # Assign directories first
      for itemName in GC_VAR_INFO:
          if GC_VAR_INFO[itemName][GC_VAR_TYPE] == GC_TYPE_DIRECTORY:
---
-2.36.0
-
