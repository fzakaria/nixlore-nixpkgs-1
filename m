From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pastebinit: 1.6.2 -> 1.7.1
Date: Tue, 20 May 2025 22:22:16 +0000
Message-ID: <409212.patch.2f385985c6f0@nixpkgs.nixlore.dev>
In-Reply-To: <409212@nixpkgs.nixlore.dev>
References: <409212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409212/commits/2f385985c6f066f54ae8622a6f731fd121cc44c6
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pastebinit/pastebinit/compare/1.6.2...1.7.1
---
 pkgs/by-name/pa/pastebinit/package.nix       | 39 ++++++++++++--------
 pkgs/by-name/pa/pastebinit/use-drv-etc.patch | 13 -------
 2 files changed, 24 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/pa/pastebinit/use-drv-etc.patch

diff --git a/pkgs/by-name/pa/pastebinit/package.nix b/pkgs/by-name/pa/pastebinit/package.nix
index d798f11ece56..c57244f6f67a 100644
--- a/pkgs/by-name/pa/pastebinit/package.nix
+++ b/pkgs/by-name/pa/pastebinit/package.nix
@@ -6,22 +6,23 @@
   libxslt,
   docbook_xsl,
   installShellFiles,
-  callPackage,
 }:
-stdenv.mkDerivation rec {
-  version = "1.6.2";
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "pastebinit";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
-    owner = pname;
-    repo = pname;
-    rev = version;
-    hash = "sha256-vuAWkHlQM6QTWarThpSbY0qrxzej0GvLU0jT2JOS/qc=";
+    owner = "pastebinit";
+    repo = "pastebinit";
+    tag = finalAttrs.version;
+    hash = "sha256-9cPo4yI0VEl1F5TB+Kl7qdpijnOVpuQm2WfsAd9bMSw=";
   };
 
-  patches = [
-    ./use-drv-etc.patch
-  ];
+  postPatch = ''
+    substituteInPlace pastebinit \
+      --replace-fail "['/usr/share', '/usr/local/share']" "['@etc@', '/usr/share', '/usr/local/share']"
+  '';
 
   nativeBuildInputs = [
     libxslt
@@ -33,10 +34,16 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
+    runHook preBuild
+
     xsltproc --nonet ${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl pastebinit.xml
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mkdir -p $out/etc
     cp -a pastebinit $out/bin
@@ -44,16 +51,18 @@ stdenv.mkDerivation rec {
     cp -a pastebin.d $out/etc
     substituteInPlace $out/bin/pastebinit --subst-var-by "etc" "$out/etc"
     installManPage pastebinit.1
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://stgraber.org/category/pastebinit/";
     description = "Software that lets you send anything you want directly to a pastebin from the command line";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       raboof
       samuel-martineau
     ];
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux ++ lib.platforms.darwin;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
diff --git a/pkgs/by-name/pa/pastebinit/use-drv-etc.patch b/pkgs/by-name/pa/pastebinit/use-drv-etc.patch
deleted file mode 100644
index 6ccd7897ddf2..000000000000
--- a/pkgs/by-name/pa/pastebinit/use-drv-etc.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/pastebinit b/pastebinit
-index 4e5f9ce..fe06bd3 100755
---- a/pastebinit
-+++ b/pastebinit
-@@ -91,7 +91,7 @@ try:
-         # Files found later override files found earlier.
-         pastebind = {}
-         confdirs = []
--        for confdir in ['/usr/share', '/usr/local/share'] \
-+        for confdir in ['@etc@', '/usr/share', '/usr/local/share'] \
-                 + list(reversed(os.environ.get('XDG_DATA_DIRS', '').split(':'))) \
-                 + list(reversed(os.environ.get('XDG_CONFIG_DIRS', '').split(':'))) \
-                 + ['/etc', '/usr/local/etc',
