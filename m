From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dumpasn1: move to by-name
Date: Sun, 24 Dec 2023 10:12:49 +0000
Message-ID: <276438.patch.fbf45df55a9a@nixpkgs.nixlore.dev>
In-Reply-To: <276438@nixpkgs.nixlore.dev>
References: <276438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276438/commits/fbf45df55a9a0eff020744f3c5ae03319b630c43
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dumpasn1/configpath.patch     | 28 +++++++++++++++
 pkgs/by-name/du/dumpasn1/package.nix          | 35 +++++++++++++++++++
 pkgs/tools/security/dumpasn1/configpath.patch | 28 ---------------
 pkgs/tools/security/dumpasn1/default.nix      | 35 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 5 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/du/dumpasn1/configpath.patch
 create mode 100644 pkgs/by-name/du/dumpasn1/package.nix
 delete mode 100644 pkgs/tools/security/dumpasn1/configpath.patch
 delete mode 100644 pkgs/tools/security/dumpasn1/default.nix

diff --git a/pkgs/by-name/du/dumpasn1/configpath.patch b/pkgs/by-name/du/dumpasn1/configpath.patch
new file mode 100644
index 000000000000..4578faafc350
--- /dev/null
+++ b/pkgs/by-name/du/dumpasn1/configpath.patch
@@ -0,0 +1,28 @@
+From ab8bd63b32b963ddc7346a2dabfd39fba8bfba72 Mon Sep 17 00:00:00 2001
+From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+Date: Sun, 13 Aug 2023 14:13:21 +0200
+Subject: [PATCH] make config path injectable during build
+
+This way a config path can be added to the list during build by
+defining the makro.
+
+Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
+---
+ dumpasn1.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/dumpasn1.c b/dumpasn1.c
+index e7bf268..94f1582 100644
+--- a/dumpasn1.c
++++ b/dumpasn1.c
+@@ -451,6 +451,10 @@ static const char *configPaths[] = {
+ 	/* General environment-based paths */
+ 	"$DUMPASN1_PATH/",
+ 
++  #ifdef DUMPASN1_CONFIG_PATH
++	DUMPASN1_CONFIG_PATH,
++  #endif /* DUMPASN1_CONFIG_PATH */
++
+ 	NULL
+ 	};
+ #endif /* OS-specific search paths */
diff --git a/pkgs/by-name/du/dumpasn1/package.nix b/pkgs/by-name/du/dumpasn1/package.nix
new file mode 100644
index 000000000000..030d73a447be
--- /dev/null
+++ b/pkgs/by-name/du/dumpasn1/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "dumpasn1";
+  version = "20230207.0.0";
+
+  src = fetchFromGitHub {
+    owner = "katexochen";
+    repo = "dumpasn1";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-r40czSLdjCYbt73zK7exCoP/kMq6+pyJfz9LKJLLaXM=";
+  };
+
+  CFLAGS = ''-DDUMPASN1_CONFIG_PATH='"$(out)/etc/"' '';
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  patches = [
+    # Allow adding a config file path during build via makro.
+    # Used to add the store path of the included config file through CFLAGS.
+    # This won't be merged upstream.
+    ./configpath.patch
+  ];
+
+  meta = with lib; {
+    description = "Display and debug ASN.1 data";
+    homepage = "https://github.com/katexochen/dumpasn1";
+    license = licenses.bsd2;
+    mainProgram = "dumpasn1";
+    maintainers = with maintainers; [ katexochen ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+})
diff --git a/pkgs/tools/security/dumpasn1/configpath.patch b/pkgs/tools/security/dumpasn1/configpath.patch
deleted file mode 100644
index 4578faafc350..000000000000
--- a/pkgs/tools/security/dumpasn1/configpath.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From ab8bd63b32b963ddc7346a2dabfd39fba8bfba72 Mon Sep 17 00:00:00 2001
-From: Paul Meyer <49727155+katexochen@users.noreply.github.com>
-Date: Sun, 13 Aug 2023 14:13:21 +0200
-Subject: [PATCH] make config path injectable during build
-
-This way a config path can be added to the list during build by
-defining the makro.
-
-Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
----
- dumpasn1.c | 4 ++++
- 1 file changed, 4 insertions(+)
-
-diff --git a/dumpasn1.c b/dumpasn1.c
-index e7bf268..94f1582 100644
---- a/dumpasn1.c
-+++ b/dumpasn1.c
-@@ -451,6 +451,10 @@ static const char *configPaths[] = {
- 	/* General environment-based paths */
- 	"$DUMPASN1_PATH/",
- 
-+  #ifdef DUMPASN1_CONFIG_PATH
-+	DUMPASN1_CONFIG_PATH,
-+  #endif /* DUMPASN1_CONFIG_PATH */
-+
- 	NULL
- 	};
- #endif /* OS-specific search paths */
diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
deleted file mode 100644
index 030d73a447be..000000000000
--- a/pkgs/tools/security/dumpasn1/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "dumpasn1";
-  version = "20230207.0.0";
-
-  src = fetchFromGitHub {
-    owner = "katexochen";
-    repo = "dumpasn1";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-r40czSLdjCYbt73zK7exCoP/kMq6+pyJfz9LKJLLaXM=";
-  };
-
-  CFLAGS = ''-DDUMPASN1_CONFIG_PATH='"$(out)/etc/"' '';
-
-  makeFlags = [ "prefix=$(out)" ];
-
-  patches = [
-    # Allow adding a config file path during build via makro.
-    # Used to add the store path of the included config file through CFLAGS.
-    # This won't be merged upstream.
-    ./configpath.patch
-  ];
-
-  meta = with lib; {
-    description = "Display and debug ASN.1 data";
-    homepage = "https://github.com/katexochen/dumpasn1";
-    license = licenses.bsd2;
-    mainProgram = "dumpasn1";
-    maintainers = with maintainers; [ katexochen ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a10cd09828ad..e7457fc68f61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7700,8 +7700,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  dumpasn1 = callPackage ../tools/security/dumpasn1 { };
-
   dumptorrent = callPackage ../tools/misc/dumptorrent { };
 
   duo-unix = callPackage ../tools/security/duo-unix { };
