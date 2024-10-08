From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] raider: move to by-name
Date: Tue, 08 Oct 2024 10:11:06 +0000
Message-ID: <347265.patch.f8d275510068@nixpkgs.nixlore.dev>
In-Reply-To: <347265@nixpkgs.nixlore.dev>
References: <347265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347265/commits/f8d2755100680e3dc5ff38ea4a8b1bb773338360
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/raider/default.nix | 63 -----------------------
 pkgs/by-name/ra/raider/package.nix        | 63 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/applications/misc/raider/default.nix
 create mode 100644 pkgs/by-name/ra/raider/package.nix

diff --git a/pkgs/applications/misc/raider/default.nix b/pkgs/applications/misc/raider/default.nix
deleted file mode 100644
index b205e1521c5a..000000000000
--- a/pkgs/applications/misc/raider/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{ appstream
-, blueprint-compiler
-, desktop-file-utils
-, fetchFromGitHub
-, gtk4
-, lib
-, libadwaita
-, meson
-, mesonEmulatorHook
-, ninja
-, pkg-config
-, stdenv
-, wrapGAppsHook4
-}:
-
-stdenv.mkDerivation rec {
-  pname = "raider";
-  version = "3.0.1";
-
-  src = fetchFromGitHub {
-    owner = "ADBeveridge";
-    repo = "raider";
-    rev = "v${version}";
-    hash = "sha256-LkGSEUoruWfEq/ttM3LkA/UjHc3ZrlvGF44HsJLntAo=";
-  };
-
-  nativeBuildInputs = [
-    appstream
-    blueprint-compiler
-    desktop-file-utils
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ];
-
-  buildInputs = [
-    gtk4
-    libadwaita
-  ];
-
-  meta = with lib; {
-    description = "Permanently delete your files (also named File Shredder)";
-    longDescription = ''
-      Raider is a shredding program built for the GNOME
-      desktop. It is meant to remove files from your
-      computer permanently. Within a certain limit, it is
-      effective. However, the way data is written physically
-      to SSDs at the hardware level ensures that shredding
-      is never perfect, and no software can fix that.
-      However, top-level agencies are usually the only ones
-      who can recover such data, due to the time, effort,
-      money and patience required to extract it effectively.
-    '';
-    homepage = "https://apps.gnome.org/Raider";
-    license = licenses.gpl3Plus;
-    mainProgram = "raider";
-    maintainers = with maintainers; [ benediktbroich aleksana ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ra/raider/package.nix b/pkgs/by-name/ra/raider/package.nix
new file mode 100644
index 000000000000..b205e1521c5a
--- /dev/null
+++ b/pkgs/by-name/ra/raider/package.nix
@@ -0,0 +1,63 @@
+{ appstream
+, blueprint-compiler
+, desktop-file-utils
+, fetchFromGitHub
+, gtk4
+, lib
+, libadwaita
+, meson
+, mesonEmulatorHook
+, ninja
+, pkg-config
+, stdenv
+, wrapGAppsHook4
+}:
+
+stdenv.mkDerivation rec {
+  pname = "raider";
+  version = "3.0.1";
+
+  src = fetchFromGitHub {
+    owner = "ADBeveridge";
+    repo = "raider";
+    rev = "v${version}";
+    hash = "sha256-LkGSEUoruWfEq/ttM3LkA/UjHc3ZrlvGF44HsJLntAo=";
+  };
+
+  nativeBuildInputs = [
+    appstream
+    blueprint-compiler
+    desktop-file-utils
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  meta = with lib; {
+    description = "Permanently delete your files (also named File Shredder)";
+    longDescription = ''
+      Raider is a shredding program built for the GNOME
+      desktop. It is meant to remove files from your
+      computer permanently. Within a certain limit, it is
+      effective. However, the way data is written physically
+      to SSDs at the hardware level ensures that shredding
+      is never perfect, and no software can fix that.
+      However, top-level agencies are usually the only ones
+      who can recover such data, due to the time, effort,
+      money and patience required to extract it effectively.
+    '';
+    homepage = "https://apps.gnome.org/Raider";
+    license = licenses.gpl3Plus;
+    mainProgram = "raider";
+    maintainers = with maintainers; [ benediktbroich aleksana ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb24fe1f83cb..e33d4cbbb665 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11651,8 +11651,6 @@ with pkgs;
 
   quilt = callPackage ../development/tools/quilt { };
 
-  raider = callPackage ../applications/misc/raider { };
-
   quota = if stdenv.hostPlatform.isLinux then linuxquota else unixtools.quota;
 
   qvge = libsForQt5.callPackage ../applications/graphics/qvge { };
