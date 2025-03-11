From: "alikindsys" <alice@blocovermelho.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etterna: init at 0.74.3
Date: Tue, 11 Mar 2025 21:04:21 +0000
Message-ID: <389089.patch.f41cf2cf30cf@nixpkgs.nixlore.dev>
In-Reply-To: <389089@nixpkgs.nixlore.dev>
References: <389089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389089/commits/f41cf2cf30cf1c0a110adab0c968ff865e06f0fc
X-GitHub-Login: alikindsys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/etternagame/etterna/releases/tag/v0.74.3
---
 maintainers/maintainer-list.nix               |   8 +-
 .../et/etterna/fix-download-manager.patch     |  16 +++
 pkgs/by-name/et/etterna/package.nix           | 109 ++++++++++++++++++
 3 files changed, 130 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/et/etterna/fix-download-manager.patch
 create mode 100644 pkgs/by-name/et/etterna/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 202946cb4f7b..71a40e63fd7f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1168,9 +1168,11 @@
     githubId = 36565196;
     name = "Alikind System";
 
-    keys = [{
-      fingerprint = "7D31 15DC D912 C15A 2781  F7BB 511C B44B C752 2A89";
-    }];
+    keys = [
+      {
+        fingerprint = "7D31 15DC D912 C15A 2781  F7BB 511C B44B C752 2A89";
+      }
+    ];
   };
   alirezameskin = {
     email = "alireza.meskin@gmail.com";
diff --git a/pkgs/by-name/et/etterna/fix-download-manager.patch b/pkgs/by-name/et/etterna/fix-download-manager.patch
new file mode 100644
index 000000000000..432eaa73db1e
--- /dev/null
+++ b/pkgs/by-name/et/etterna/fix-download-manager.patch
@@ -0,0 +1,16 @@
+diff --git a/src/Etterna/Singletons/DownloadManager.cpp b/src/Etterna/Singletons/DownloadManager.cpp
+index b42ccd30..3606107d 100644
+--- a/src/Etterna/Singletons/DownloadManager.cpp
++++ b/src/Etterna/Singletons/DownloadManager.cpp
+@@ -6265,7 +6265,10 @@ Download::Install()
+ {
+ 	Core::Platform::requestUserAttention();
+ 	Message* msg;
+-	if (!SongManager::InstallSmzip(m_TempFileName))
++
++	auto path = FILEMAN->ResolvePath(m_TempFileName);
++
++	if (!SongManager::InstallSmzip(path))
+ 		msg = new Message("DownloadFailed");
+ 	else
+ 		msg = new Message("PackDownloaded");
diff --git a/pkgs/by-name/et/etterna/package.nix b/pkgs/by-name/et/etterna/package.nix
new file mode 100644
index 000000000000..7221ced0f88d
--- /dev/null
+++ b/pkgs/by-name/et/etterna/package.nix
@@ -0,0 +1,109 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  makeDesktopItem,
+  copyDesktopItems,
+  # deps
+  cmake,
+  pkg-config,
+  openssl,
+  libGLU,
+  xorg,
+  alsa-lib,
+  libjack2,
+  libpulseaudio,
+  libogg,
+  sse2neon,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "etterna";
+  version = "0.74.3";
+
+  src = fetchFromGitHub {
+    owner = "etternagame";
+    repo = "etterna";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zzCk6axISswfTAk7rRha5HFzIHQ0AjpAZyAWzH+Cn1s=";
+  };
+
+  patches = [ ./fix-download-manager.patch ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    openssl
+    alsa-lib
+    libjack2
+    libpulseaudio
+    libGLU
+    libogg
+    sse2neon
+    xorg.libXinerama
+    xorg.libXrandr
+    xorg.libX11
+    xorg.libXext # Needed for DPMS
+    xorg.libXvMC
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "etterna";
+      desktopName = "Etterna";
+      genericName = "Rhythm and dance game";
+      icon = "etterna";
+      tryExec = "etterna";
+      exec = "etterna";
+      categories = [
+        "Application"
+        "Game"
+        "ArcadeGame"
+      ];
+      comment = "A cross-platform rhythm video game.";
+      terminal = false;
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,share/etterna}
+    mkdir -p $out/share/applications
+    # copy select necessary game files into virtual fs
+    cp -r /build/source/{Announcers,Assets,BGAnimations,BackgroundEffects,BackgroundTransitions,Data,GameTools,NoteSkins,Scripts,Themes} "$out/share/etterna"
+
+    # copy binary
+    cp /build/source/Etterna $out/bin/.etterna-unwrapped
+
+    # Install the Icon
+    install -Dm644 /build/source/Docs/images/etterna-logo-light.svg "$out/share/icons/hicolor/scalable/apps/etterna.svg"
+
+    # wacky insertion of wrapper directly into phase, so that $out is set
+    cat > $out/bin/etterna << EOF
+    #!${stdenv.shell}
+    export ETTERNA_ROOT_DIR="\$HOME/.local/share/etterna"
+    export ETTERNA_ADDITIONAL_ROOT_DIRS="$out/share/etterna"
+    echo "HOME: \$HOME"
+    echo "PWD: \$(pwd)"
+    echo "ETTERNA_ADDITIONAL_ROOT_DIRS: \$ETTERNA_ADDITIONAL_ROOT_DIRS"
+    exec $out/bin/.etterna-unwrapped "\$@"
+    EOF
+    chmod +x $out/bin/etterna
+    runHook postInstall
+  '';
+
+  cmakeFlags = [ "-D WITH_CRASHPAD=OFF" ];
+
+  meta = {
+    description = "Advanced cross-platform rhythm game focused on keyboard play";
+    homepage = "https://etternaonline.com";
+    changelog = "https://github.com/etternagame/etterna/release/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alikindsys ];
+    mainProgram = "etterna";
+  };
+})
