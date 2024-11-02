From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] bsnes-hd: migrate to by-name
Date: Sat, 02 Nov 2024 12:08:49 +0000
Message-ID: <353102.patch.f5820ce82761@nixpkgs.nixlore.dev>
In-Reply-To: <353102@nixpkgs.nixlore.dev>
References: <353102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353102/commits/f5820ce82761b3ddda396ea238b57fd97d4f7d29
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/bsnes/bsnes-hd/default.nix      | 80 -------------------
 .../bsnes-hd/macos-copy-app-to-prefix.patch   | 18 -----
 .../macos-replace-sips-with-png2icns.patch    | 13 ---
 .../bsnes-hd/macos-copy-app-to-prefix.patch   | 18 +++++
 .../macos-replace-sips-with-png2icns.patch    | 13 +++
 pkgs/by-name/bs/bsnes-hd/package.nix          | 80 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 111 insertions(+), 113 deletions(-)
 delete mode 100644 pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
 delete mode 100644 pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch
 delete mode 100644 pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch
 create mode 100644 pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch
 create mode 100644 pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch
 create mode 100644 pkgs/by-name/bs/bsnes-hd/package.nix

diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix b/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
deleted file mode 100644
index eeaa642f1c21..000000000000
--- a/pkgs/applications/emulators/bsnes/bsnes-hd/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch
-, pkg-config
-, wrapGAppsHook3
-, libX11, libXv
-, udev
-, SDL2
-, gtk3, gtksourceview3
-, alsa-lib, libao, openal, libpulseaudio
-, libicns, makeWrapper, apple-sdk_11
-}:
-
-stdenv.mkDerivation {
-  pname = "bsnes-hd";
-  version = "10.6-beta";
-
-  src = fetchFromGitHub {
-    owner = "DerKoun";
-    repo = "bsnes-hd";
-    rev = "beta_10_6";
-    sha256 = "0f3cd89fd0lqskzj98cc1pzmdbscq0psdjckp86w94rbchx7iw4h";
-  };
-
-  patches = [
-    # Replace invocation of `sips` with an equivalent invocation of `png2icns`
-    # while assembling the .app directory hierarchy in the macos build. The
-    # `sips` executable isn't in our environment during the build, but
-    # `png2icns` is available by way of the dependency on libicns.
-    ./macos-replace-sips-with-png2icns.patch
-
-    # During `make install` on macos the Makefile wants to move the .app into
-    # the current user's home directory. This patches the Makefile such that
-    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
-    # be set to $out, so this will result in the .app ending up in the
-    # Applications directory in the current nix profile.
-    ./macos-copy-app-to-prefix.patch
-
-    # Fix build against gcc-13:
-    #   https://github.com/DerKoun/bsnes-hd/pull/124
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/DerKoun/bsnes-hd/commit/587e496f667970d60b6ea29976c171da1681388e.patch";
-      hash = "sha256-7KBXh8b4xGTzgV2Pt8B1eFZHOaXcCKXKzqGOf0rFG0c=";
-    })
-  ];
-
-  nativeBuildInputs = [ pkg-config ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libicns makeWrapper ];
-
-  buildInputs = [ SDL2 libao ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 libXv udev gtk3 gtksourceview3 alsa-lib openal libpulseaudio ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [ "-C" "bsnes" "prefix=$(out)" ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ "hiro=gtk3" ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "hiro=cocoa" ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/bin
-    makeWrapper $out/{Applications/bsnes.app/Contents/MacOS,bin}/bsnes
-  '';
-
-  # https://github.com/bsnes-emu/bsnes/issues/107
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    gappsWrapperArgs+=(
-      --prefix GDK_BACKEND : x11
-    )
-  '';
-
-  meta = with lib; {
-    description = "Fork of bsnes that adds HD video features";
-    homepage = "https://github.com/DerKoun/bsnes-hd";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ stevebob ];
-    platforms = platforms.unix;
-    mainProgram = "bsnes";
-  };
-}
diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch b/pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch
deleted file mode 100644
index d38efbc99bce..000000000000
--- a/pkgs/applications/emulators/bsnes/bsnes-hd/macos-copy-app-to-prefix.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
-index 7a3ab9f..ec8a1a4 100644
---- a/bsnes/target-bsnes/GNUmakefile
-+++ b/bsnes/target-bsnes/GNUmakefile
-@@ -43,11 +43,8 @@ ifeq ($(platform),windows)
- else ifeq ($(shell id -un),root)
- 	$(error "make install should not be run as root")
- else ifeq ($(platform),macos)
--	mkdir -p ~/Library/Application\ Support/$(name)/
--	mkdir -p ~/Library/Application\ Support/$(name)/Database/
--	mkdir -p ~/Library/Application\ Support/$(name)/Firmware/
--	mkdir -p ~/Library/Application\ Support/$(name)/Shaders/
--	cp -R out/$(name).app /Applications/$(name).app
-+	mkdir -p $(prefix)/Applications
-+	cp -R out/$(name).app $(prefix)/Applications
- else ifneq ($(filter $(platform),linux bsd),)
- 	mkdir -p $(prefix)/bin/
- 	mkdir -p $(prefix)/share/applications/
diff --git a/pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch b/pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch
deleted file mode 100644
index 85adb33e3ab4..000000000000
--- a/pkgs/applications/emulators/bsnes/bsnes-hd/macos-replace-sips-with-png2icns.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
-index 4c67bde..7a3ab9f 100644
---- a/bsnes/target-bsnes/GNUmakefile
-+++ b/bsnes/target-bsnes/GNUmakefile
-@@ -33,7 +33,7 @@ ifeq ($(platform),macos)
- 	cp Database/* out/$(name).app/Contents/MacOS/Database/
- 	cp -r ../shaders/* out/$(name).app/Contents/macOS/Shaders/
- 	cp $(ui)/resource/$(name).plist out/$(name).app/Contents/Info.plist
--	sips -s format icns $(ui)/resource/$(name).png --out out/$(name).app/Contents/Resources/$(name).icns
-+	png2icns out/$(name).app/Contents/Resources/$(name).icns $(ui)/resource/$(name).png
- endif
- 
- verbose: hiro.verbose ruby.verbose nall.verbose all;
diff --git a/pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch b/pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch
new file mode 100644
index 000000000000..d38efbc99bce
--- /dev/null
+++ b/pkgs/by-name/bs/bsnes-hd/macos-copy-app-to-prefix.patch
@@ -0,0 +1,18 @@
+diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
+index 7a3ab9f..ec8a1a4 100644
+--- a/bsnes/target-bsnes/GNUmakefile
++++ b/bsnes/target-bsnes/GNUmakefile
+@@ -43,11 +43,8 @@ ifeq ($(platform),windows)
+ else ifeq ($(shell id -un),root)
+ 	$(error "make install should not be run as root")
+ else ifeq ($(platform),macos)
+-	mkdir -p ~/Library/Application\ Support/$(name)/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Database/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Firmware/
+-	mkdir -p ~/Library/Application\ Support/$(name)/Shaders/
+-	cp -R out/$(name).app /Applications/$(name).app
++	mkdir -p $(prefix)/Applications
++	cp -R out/$(name).app $(prefix)/Applications
+ else ifneq ($(filter $(platform),linux bsd),)
+ 	mkdir -p $(prefix)/bin/
+ 	mkdir -p $(prefix)/share/applications/
diff --git a/pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch b/pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch
new file mode 100644
index 000000000000..85adb33e3ab4
--- /dev/null
+++ b/pkgs/by-name/bs/bsnes-hd/macos-replace-sips-with-png2icns.patch
@@ -0,0 +1,13 @@
+diff --git a/bsnes/target-bsnes/GNUmakefile b/bsnes/target-bsnes/GNUmakefile
+index 4c67bde..7a3ab9f 100644
+--- a/bsnes/target-bsnes/GNUmakefile
++++ b/bsnes/target-bsnes/GNUmakefile
+@@ -33,7 +33,7 @@ ifeq ($(platform),macos)
+ 	cp Database/* out/$(name).app/Contents/MacOS/Database/
+ 	cp -r ../shaders/* out/$(name).app/Contents/macOS/Shaders/
+ 	cp $(ui)/resource/$(name).plist out/$(name).app/Contents/Info.plist
+-	sips -s format icns $(ui)/resource/$(name).png --out out/$(name).app/Contents/Resources/$(name).icns
++	png2icns out/$(name).app/Contents/Resources/$(name).icns $(ui)/resource/$(name).png
+ endif
+ 
+ verbose: hiro.verbose ruby.verbose nall.verbose all;
diff --git a/pkgs/by-name/bs/bsnes-hd/package.nix b/pkgs/by-name/bs/bsnes-hd/package.nix
new file mode 100644
index 000000000000..eeaa642f1c21
--- /dev/null
+++ b/pkgs/by-name/bs/bsnes-hd/package.nix
@@ -0,0 +1,80 @@
+{ lib, stdenv, fetchFromGitHub, fetchpatch
+, pkg-config
+, wrapGAppsHook3
+, libX11, libXv
+, udev
+, SDL2
+, gtk3, gtksourceview3
+, alsa-lib, libao, openal, libpulseaudio
+, libicns, makeWrapper, apple-sdk_11
+}:
+
+stdenv.mkDerivation {
+  pname = "bsnes-hd";
+  version = "10.6-beta";
+
+  src = fetchFromGitHub {
+    owner = "DerKoun";
+    repo = "bsnes-hd";
+    rev = "beta_10_6";
+    sha256 = "0f3cd89fd0lqskzj98cc1pzmdbscq0psdjckp86w94rbchx7iw4h";
+  };
+
+  patches = [
+    # Replace invocation of `sips` with an equivalent invocation of `png2icns`
+    # while assembling the .app directory hierarchy in the macos build. The
+    # `sips` executable isn't in our environment during the build, but
+    # `png2icns` is available by way of the dependency on libicns.
+    ./macos-replace-sips-with-png2icns.patch
+
+    # During `make install` on macos the Makefile wants to move the .app into
+    # the current user's home directory. This patches the Makefile such that
+    # the .app ends up in $(prefix)/Applications. The $(prefix) variable will
+    # be set to $out, so this will result in the .app ending up in the
+    # Applications directory in the current nix profile.
+    ./macos-copy-app-to-prefix.patch
+
+    # Fix build against gcc-13:
+    #   https://github.com/DerKoun/bsnes-hd/pull/124
+    (fetchpatch {
+      name = "gcc-13.patch";
+      url = "https://github.com/DerKoun/bsnes-hd/commit/587e496f667970d60b6ea29976c171da1681388e.patch";
+      hash = "sha256-7KBXh8b4xGTzgV2Pt8B1eFZHOaXcCKXKzqGOf0rFG0c=";
+    })
+  ];
+
+  nativeBuildInputs = [ pkg-config ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ libicns makeWrapper ];
+
+  buildInputs = [ SDL2 libao ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ libX11 libXv udev gtk3 gtksourceview3 alsa-lib openal libpulseaudio ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_11 ];
+
+  enableParallelBuilding = true;
+
+  makeFlags = [ "-C" "bsnes" "prefix=$(out)" ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ "hiro=gtk3" ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ "hiro=cocoa" ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/bin
+    makeWrapper $out/{Applications/bsnes.app/Contents/MacOS,bin}/bsnes
+  '';
+
+  # https://github.com/bsnes-emu/bsnes/issues/107
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(
+      --prefix GDK_BACKEND : x11
+    )
+  '';
+
+  meta = with lib; {
+    description = "Fork of bsnes that adds HD video features";
+    homepage = "https://github.com/DerKoun/bsnes-hd";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ stevebob ];
+    platforms = platforms.unix;
+    mainProgram = "bsnes";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04ebdb0c4130..79cb0c847789 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1440,8 +1440,6 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/BSNES
 
-  bsnes-hd = callPackage ../applications/emulators/bsnes/bsnes-hd { };
-
   ### APPLICATIONS/EMULATORS/DOLPHIN-EMU
 
   dolphin-emu = qt6Packages.callPackage ../applications/emulators/dolphin-emu {
