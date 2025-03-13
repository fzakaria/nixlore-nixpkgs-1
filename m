From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] macopix: move to by-name/
Date: Thu, 13 Mar 2025 03:19:13 +0000
Message-ID: <389421.patch.c164967d9495@nixpkgs.nixlore.dev>
In-Reply-To: <389421@nixpkgs.nixlore.dev>
References: <389421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389421/commits/c164967d949515b9edfa186005fcb7318dbffc9f
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macopix/package.nix | 54 +++++++++++++++++++++++++++++
 pkgs/games/macopix/default.nix      | 48 -------------------------
 pkgs/top-level/all-packages.nix     |  4 ---
 3 files changed, 54 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ma/macopix/package.nix
 delete mode 100644 pkgs/games/macopix/default.nix

diff --git a/pkgs/by-name/ma/macopix/package.nix b/pkgs/by-name/ma/macopix/package.nix
new file mode 100644
index 000000000000..9893cd314807
--- /dev/null
+++ b/pkgs/by-name/ma/macopix/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gtk3,
+  openssl,
+  versionCheckHook,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "macopix";
+  version = "3.4.0";
+
+  # GitHub does not contain tags
+  # https://github.com/chimari/MaCoPiX/issues/6
+  src = fetchurl {
+    url = "http://rosegray.sakura.ne.jp/macopix/macopix-${version}.tar.gz";
+    hash = "sha256-1AjqdPPCc9UQWqLdWlA+Va+MmvKL8dAIfJURPifN7RI=";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    gtk3
+    openssl
+  ];
+
+  preConfigure = ''
+    # Build fails on Linux with windres.
+    export ac_cv_prog_WINDRES=
+  '';
+
+  enableParallelBuilding = true;
+
+  # Workaround build failure on -fno-common toolchains:
+  #   ld: dnd.o:src/main.h:136: multiple definition of
+  #     `MENU_EXT'; main.o:src/main.h:136: first defined here
+  env.NIX_CFLAGS_COMPILE = "-fcommon";
+
+  NIX_LDFLAGS = "-lX11";
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Mascot Constructive Pilot for X";
+    mainProgram = "macopix";
+    homepage = "http://rosegray.sakura.ne.jp/macopix/index-e.html";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/games/macopix/default.nix b/pkgs/games/macopix/default.nix
deleted file mode 100644
index 06ba50a18583..000000000000
--- a/pkgs/games/macopix/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gtk,
-  openssl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "macopix";
-  version = "1.7.4";
-
-  # GitHub does not contain tags
-  # https://github.com/chimari/MaCoPiX/issues/6
-  src = fetchurl {
-    url = "http://rosegray.sakura.ne.jp/macopix/macopix-${version}.tar.gz";
-    hash = "sha256-1AjqdPPCc9UQWqLdWlA+Va+MmvKL8dAIfJURPifN7RI=";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    gtk
-    openssl
-  ];
-
-  preConfigure = ''
-    # Build fails on Linux with windres.
-    export ac_cv_prog_WINDRES=
-  '';
-
-  enableParallelBuilding = true;
-
-  # Workaround build failure on -fno-common toolchains:
-  #   ld: dnd.o:src/main.h:136: multiple definition of
-  #     `MENU_EXT'; main.o:src/main.h:136: first defined here
-  env.NIX_CFLAGS_COMPILE = "-fcommon";
-
-  NIX_LDFLAGS = "-lX11";
-
-  meta = {
-    description = "Mascot Constructive Pilot for X";
-    mainProgram = "macopix";
-    homepage = "http://rosegray.sakura.ne.jp/macopix/index-e.html";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6077c3da6892..c358432752f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16250,10 +16250,6 @@ with pkgs;
   liquidwar5 = callPackage ../games/liquidwar/5.nix {
   };
 
-  macopix = callPackage ../games/macopix {
-    gtk = gtk3;
-  };
-
   maptool = callPackage ../games/maptool {
     # MapTool is fussy about which JRE it uses; OpenJDK will leave it hanging
     # at launch in a class initialization deadlock. MapTool ships Temurin with
