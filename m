From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abiword: 3.0.6 -> 0-unstable-2024-11-02; enable darwin
Date: Wed, 04 Jun 2025 02:26:54 +0000
Message-ID: <413769.patch.9cb718660c76@nixpkgs.nixlore.dev>
In-Reply-To: <413769@nixpkgs.nixlore.dev>
References: <413769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413769/commits/9cb718660c765a6a90d3ff347e4476ec196ce871
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 ...-nonnull-implicit-this-build-failure.patch | 51 +++++++++++++++++++
 pkgs/by-name/ab/abiword/package.nix           | 45 +++++++++++-----
 pkgs/top-level/all-packages.nix               |  5 ++
 3 files changed, 87 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/ab/abiword/fix-nonnull-implicit-this-build-failure.patch

diff --git a/pkgs/by-name/ab/abiword/fix-nonnull-implicit-this-build-failure.patch b/pkgs/by-name/ab/abiword/fix-nonnull-implicit-this-build-failure.patch
new file mode 100644
index 000000000000..9f6e539f2a39
--- /dev/null
+++ b/pkgs/by-name/ab/abiword/fix-nonnull-implicit-this-build-failure.patch
@@ -0,0 +1,51 @@
+From b485f663cea55dcd46f1a7f731044ffe53829807 Mon Sep 17 00:00:00 2001
+From: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
+Date: Tue, 3 Jun 2025 21:54:53 -0400
+Subject: [PATCH] fix: Don't ABI_NONNULL implicit this * argument
+
+Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
+---
+ src/af/xap/xp/xap_DialogFactory.h | 4 ++--
+ src/af/xap/xp/xap_Module.h        | 4 ++--
+ 2 files changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/src/af/xap/xp/xap_DialogFactory.h b/src/af/xap/xp/xap_DialogFactory.h
+index c533fb274..b8877767e 100644
+--- a/src/af/xap/xp/xap_DialogFactory.h
++++ b/src/af/xap/xp/xap_DialogFactory.h
+@@ -77,7 +77,7 @@ public:
+ 
+ 	XAP_Dialog *		requestDialog(XAP_Dialog_Id id);
+ 	XAP_Dialog *		justMakeTheDialog(XAP_Dialog_Id id);
+-	void				releaseDialog(XAP_Dialog * pDialog) ABI_NONNULL(1, 2);
++	void				releaseDialog(XAP_Dialog * pDialog) ABI_NONNULL(2);
+ 	XAP_Dialog_Id getNextId(void) const;
+ 	XAP_Dialog_Id		registerDialog(XAP_Dialog *(*pStaticConstructor)(XAP_DialogFactory *, XAP_Dialog_Id id),XAP_Dialog_Type iDialogType);
+ 	void				unregisterDialog(XAP_Dialog_Id id);
+@@ -86,7 +86,7 @@ public:
+ 	bool				unregisterNotebookPage(XAP_Dialog_Id dialog, const XAP_NotebookDialog::Page * page);
+ 
+ protected:
+-	bool				_findDialogInTable(XAP_Dialog_Id id, UT_sint32 * pIndex) const ABI_NONNULL(1, 3);
++	bool				_findDialogInTable(XAP_Dialog_Id id, UT_sint32 * pIndex) const ABI_NONNULL(3);
+ 
+ 	XAP_App *			m_pApp;
+ 	XAP_Frame *			m_pFrame;
+diff --git a/src/af/xap/xp/xap_Module.h b/src/af/xap/xp/xap_Module.h
+index d972b1e2f..e05af8285 100644
+--- a/src/af/xap/xp/xap_Module.h
++++ b/src/af/xap/xp/xap_Module.h
+@@ -95,8 +95,8 @@ private:
+ 	bool unregisterThySelf ();
+ 	bool supportsAbiVersion (UT_uint32 major, UT_uint32 minor,
+ 							 UT_uint32 release);
+-	inline void setCreator (XAP_ModuleManager * creator) ABI_NONNULL(1) {m_creator = creator;}
+-	inline void setLoaded (bool bLoaded) ABI_NONNULL(1) {m_bLoaded = bLoaded;}
++	inline void setCreator (XAP_ModuleManager * creator) {m_creator = creator;}
++	inline void setLoaded (bool bLoaded) {m_bLoaded = bLoaded;}
+ 
+ public:
+ 
+-- 
+2.49.0
+
diff --git a/pkgs/by-name/ab/abiword/package.nix b/pkgs/by-name/ab/abiword/package.nix
index 37e919caf1bb..1d53e2fee397 100644
--- a/pkgs/by-name/ab/abiword/package.nix
+++ b/pkgs/by-name/ab/abiword/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   autoreconfHook269,
   autoconf-archive,
   pkg-config,
@@ -20,29 +21,39 @@
   libxslt,
   goffice,
   wrapGAppsHook3,
-  gitUpdater,
+  unstableGitUpdater,
+  desktopToDarwinBundle,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "abiword";
-  version = "3.0.6";
+  version = "0-unstable-2024-11-02";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "AbiWord";
-    rev = "refs/tags/release-${version}";
-    hash = "sha256-PPK4O+NKXdl7DKPOgGlVyCFTol8hhmtq0wdTTtwKQ/4=";
+    rev = "542cb5c8aa0a97efd033f78d29f706d1fbae74e7";
+    hash = "sha256-1/lr0sCHhDAJCSnbTxIyoe7GOiJlnjcXqItpP9VO0GE=";
   };
 
-  nativeBuildInputs = [
-    autoreconfHook269
-    autoconf-archive
-    pkg-config
-    wrapGAppsHook3
-    perl
+  patches = [
+    # https://gitlab.gnome.org/World/AbiWord/-/merge_requests/19
+    ./fix-nonnull-implicit-this-build-failure.patch
   ];
 
+  nativeBuildInputs =
+    [
+      autoreconfHook269
+      autoconf-archive
+      pkg-config
+      wrapGAppsHook3
+      perl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      desktopToDarwinBundle
+    ];
+
   buildInputs = [
     gtk3
     librsvg
@@ -64,14 +75,20 @@ stdenv.mkDerivation rec {
 
   postPatch = ''
     patchShebangs ./tools/cdump/xp/cdump.pl ./po/ui-backport.pl
+
+    # cocoa implementation is broken and incomplete
+    substituteInPlace configure.ac \
+      --replace-fail 'TOOLKIT="cocoa"' 'TOOLKIT="gtk"'
   '';
 
   preAutoreconf = ''
     ./autogen-common.sh
   '';
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "release-";
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-ljpeg -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lgmodule-2.0";
+
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true; # tags are not defined on the master branch
   };
 
   meta = with lib; {
@@ -79,7 +96,7 @@ stdenv.mkDerivation rec {
     mainProgram = "abiword";
     homepage = "https://gitlab.gnome.org/World/AbiWord/";
     license = licenses.gpl3;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [
       pSub
       ylwghst
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5accf1cff649..fda4dce65a6e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16937,6 +16937,11 @@ with pkgs;
     fltk = fltk13;
   };
 
+  abiword = callPackage ../by-name/ab/abiword/package.nix {
+    # Use an older version of llvm that doesn't error on char_traits violations
+    stdenv = if stdenv.hostPlatform.isDarwin then llvmPackages_16.stdenv else stdenv;
+  };
+
   cantata = callPackage ../by-name/ca/cantata/package.nix {
     ffmpeg = ffmpeg_6;
   };
