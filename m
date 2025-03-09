From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macopix: move to by-name/
Date: Sun, 09 Mar 2025 23:35:33 +0000
Message-ID: <388566.patch.553197db5079@nixpkgs.nixlore.dev>
In-Reply-To: <388566@nixpkgs.nixlore.dev>
References: <388566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388566/commits/553197db50797fa87ac4802b271ce30b5087202e
X-GitHub-Login: petrzjunior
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
index bfc6196f1ad6..a7a2449f936a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16265,10 +16265,6 @@ with pkgs;
   liquidwar5 = callPackage ../games/liquidwar/5.nix {
   };
 
-  macopix = callPackage ../games/macopix {
-    gtk = gtk3;
-  };
-
   maptool = callPackage ../games/maptool {
     # MapTool is fussy about which JRE it uses; OpenJDK will leave it hanging
     # at launch in a class initialization deadlock. MapTool ships Temurin with
