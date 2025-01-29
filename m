From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] teamspeak{6-client,_server}: move to pkgs/by-name
Date: Wed, 29 Jan 2025 13:18:57 +0000
Message-ID: <377748.patch.e2d58e52d213@nixpkgs.nixlore.dev>
In-Reply-To: <377748@nixpkgs.nixlore.dev>
References: <377748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377748/commits/e2d58e52d2130a9befe5a4e2a797417c8dc90b93
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/teamspeak/client6.nix  | 122 ------------------
 .../instant-messengers/teamspeak/server.nix   |  82 ------------
 pkgs/by-name/te/teamspeak6-client/package.nix | 122 ++++++++++++++++++
 pkgs/by-name/te/teamspeak_server/package.nix  |  82 ++++++++++++
 pkgs/top-level/all-packages.nix               |   3 -
 5 files changed, 204 insertions(+), 207 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
 delete mode 100644 pkgs/applications/networking/instant-messengers/teamspeak/server.nix
 create mode 100644 pkgs/by-name/te/teamspeak6-client/package.nix
 create mode 100644 pkgs/by-name/te/teamspeak_server/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
deleted file mode 100644
index aad5a9954efb..000000000000
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  autoPatchelfHook,
-  copyDesktopItems,
-  makeDesktopItem,
-  makeWrapper,
-  alsa-lib,
-  at-spi2-atk,
-  atk,
-  cairo,
-  cups,
-  dbus,
-  gcc-unwrapped,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libdrm,
-  libnotify,
-  libpulseaudio,
-  libxkbcommon,
-  libgbm,
-  nss,
-  udev,
-  libGL,
-  xorg,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "teamspeak6-client";
-  version = "6.0.0-beta2";
-
-  src = fetchurl {
-    # check https://teamspeak.com/en/downloads/#ts6 for version and checksum
-    url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.gz";
-    hash = "sha256-3jNPv3uQ2RztR1p4XQNLUg5IVrvW/dcdtqXdiGJKVSs=";
-  };
-
-  sourceRoot = ".";
-
-  propagatedBuildInputs = [
-    alsa-lib
-    at-spi2-atk
-    atk
-    cairo
-    cups.lib
-    dbus
-    gcc-unwrapped.lib
-    gdk-pixbuf
-    glib
-    gtk3
-    libdrm
-    libnotify
-    libpulseaudio
-    libxkbcommon
-    libgbm
-    nss
-    xorg.libX11
-    xorg.libXScrnSaver
-    xorg.libXdamage
-    xorg.libXfixes
-    xorg.libxshmfence
-    xorg.libXtst
-  ];
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    copyDesktopItems
-    makeWrapper
-  ];
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "TeamSpeak";
-      exec = "TeamSpeak";
-      icon = "teamspeak6-client";
-      desktopName = "teamspeak6-client";
-      comment = "TeamSpeak Voice Communication Client";
-      categories = [
-        "Audio"
-        "AudioVideo"
-        "Chat"
-        "Network"
-      ];
-    })
-  ];
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/teamspeak6-client $out/share/icons/hicolor/64x64/apps/
-
-    cp -a * $out/share/teamspeak6-client
-    cp logo-256.png $out/share/icons/hicolor/64x64/apps/teamspeak6-client.png
-
-    makeWrapper $out/share/teamspeak6-client/TeamSpeak $out/bin/TeamSpeak \
-      --prefix LD_LIBRARY_PATH : "${
-        lib.makeLibraryPath [
-          udev
-          libGL
-        ]
-      }"
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "TeamSpeak voice communication tool (beta version)";
-    homepage = "https://teamspeak.com/";
-    license = lib.licenses.teamspeak;
-    mainProgram = "TeamSpeak";
-    maintainers = with lib.maintainers; [
-      gepbird
-      jojosch
-    ];
-    platforms = [ "x86_64-linux" ];
-  };
-})
diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix b/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
deleted file mode 100644
index 424be4a2d7d9..000000000000
--- a/pkgs/applications/networking/instant-messengers/teamspeak/server.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libpq,
-  autoPatchelfHook,
-  writeScript,
-}:
-
-let
-  arch = if stdenv.hostPlatform.is64bit then "amd64" else "x86";
-in
-stdenv.mkDerivation rec {
-  pname = "teamspeak-server";
-  version = "3.13.7";
-
-  src = fetchurl {
-    url = "https://files.teamspeak-services.com/releases/server/${version}/teamspeak3-server_linux_${arch}-${version}.tar.bz2";
-    sha256 =
-      if stdenv.hostPlatform.is64bit then
-        "sha256-d1pXMamAmAHkyPkGbNm8ViobNoVTE5wSSfKgdA1QBB4="
-      else
-        "sha256-aMEDOnvBeKfzG8lDFhU8I5DYgG53IsCDBMV2MUyJi2g=";
-  };
-
-  buildInputs = [
-    stdenv.cc.cc
-    libpq
-  ];
-
-  nativeBuildInputs = [ autoPatchelfHook ];
-
-  installPhase = ''
-    runHook preInstall
-
-    # Install files.
-    mkdir -p $out/lib/teamspeak
-    mv * $out/lib/teamspeak/
-
-    # Make symlinks to the binaries from bin.
-    mkdir -p $out/bin/
-    ln -s $out/lib/teamspeak/ts3server $out/bin/ts3server
-    ln -s $out/lib/teamspeak/tsdns/tsdnsserver $out/bin/tsdnsserver
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = writeScript "update-teampeak-server" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p common-updater-scripts curl gnugrep gnused jq pup
-
-    set -eu -o pipefail
-
-    version=$( \
-      curl https://www.teamspeak.com/en/downloads/ \
-        | pup "#server .linux .version json{}" \
-        | jq -r ".[0].text"
-    )
-
-    versionOld=$(nix-instantiate --eval --strict -A "teamspeak_server.version")
-
-    nixFile=pkgs/applications/networking/instant-messengers/teamspeak/server.nix
-
-    update-source-version teamspeak_server "$version" --system=i686-linux
-
-    sed -i -e "s/version = \"$version\";/version = $versionOld;/" "$nixFile"
-
-    update-source-version teamspeak_server "$version" --system=x86_64-linux
-  '';
-
-  meta = with lib; {
-    description = "TeamSpeak voice communication server";
-    homepage = "https://teamspeak.com/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.teamspeak;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [
-      arobyn
-      gerschtli
-    ];
-  };
-}
diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
new file mode 100644
index 000000000000..aad5a9954efb
--- /dev/null
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-atk,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  gcc-unwrapped,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libdrm,
+  libnotify,
+  libpulseaudio,
+  libxkbcommon,
+  libgbm,
+  nss,
+  udev,
+  libGL,
+  xorg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "teamspeak6-client";
+  version = "6.0.0-beta2";
+
+  src = fetchurl {
+    # check https://teamspeak.com/en/downloads/#ts6 for version and checksum
+    url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.gz";
+    hash = "sha256-3jNPv3uQ2RztR1p4XQNLUg5IVrvW/dcdtqXdiGJKVSs=";
+  };
+
+  sourceRoot = ".";
+
+  propagatedBuildInputs = [
+    alsa-lib
+    at-spi2-atk
+    atk
+    cairo
+    cups.lib
+    dbus
+    gcc-unwrapped.lib
+    gdk-pixbuf
+    glib
+    gtk3
+    libdrm
+    libnotify
+    libpulseaudio
+    libxkbcommon
+    libgbm
+    nss
+    xorg.libX11
+    xorg.libXScrnSaver
+    xorg.libXdamage
+    xorg.libXfixes
+    xorg.libxshmfence
+    xorg.libXtst
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "TeamSpeak";
+      exec = "TeamSpeak";
+      icon = "teamspeak6-client";
+      desktopName = "teamspeak6-client";
+      comment = "TeamSpeak Voice Communication Client";
+      categories = [
+        "Audio"
+        "AudioVideo"
+        "Chat"
+        "Network"
+      ];
+    })
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/teamspeak6-client $out/share/icons/hicolor/64x64/apps/
+
+    cp -a * $out/share/teamspeak6-client
+    cp logo-256.png $out/share/icons/hicolor/64x64/apps/teamspeak6-client.png
+
+    makeWrapper $out/share/teamspeak6-client/TeamSpeak $out/bin/TeamSpeak \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          udev
+          libGL
+        ]
+      }"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "TeamSpeak voice communication tool (beta version)";
+    homepage = "https://teamspeak.com/";
+    license = lib.licenses.teamspeak;
+    mainProgram = "TeamSpeak";
+    maintainers = with lib.maintainers; [
+      gepbird
+      jojosch
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/te/teamspeak_server/package.nix b/pkgs/by-name/te/teamspeak_server/package.nix
new file mode 100644
index 000000000000..424be4a2d7d9
--- /dev/null
+++ b/pkgs/by-name/te/teamspeak_server/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libpq,
+  autoPatchelfHook,
+  writeScript,
+}:
+
+let
+  arch = if stdenv.hostPlatform.is64bit then "amd64" else "x86";
+in
+stdenv.mkDerivation rec {
+  pname = "teamspeak-server";
+  version = "3.13.7";
+
+  src = fetchurl {
+    url = "https://files.teamspeak-services.com/releases/server/${version}/teamspeak3-server_linux_${arch}-${version}.tar.bz2";
+    sha256 =
+      if stdenv.hostPlatform.is64bit then
+        "sha256-d1pXMamAmAHkyPkGbNm8ViobNoVTE5wSSfKgdA1QBB4="
+      else
+        "sha256-aMEDOnvBeKfzG8lDFhU8I5DYgG53IsCDBMV2MUyJi2g=";
+  };
+
+  buildInputs = [
+    stdenv.cc.cc
+    libpq
+  ];
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # Install files.
+    mkdir -p $out/lib/teamspeak
+    mv * $out/lib/teamspeak/
+
+    # Make symlinks to the binaries from bin.
+    mkdir -p $out/bin/
+    ln -s $out/lib/teamspeak/ts3server $out/bin/ts3server
+    ln -s $out/lib/teamspeak/tsdns/tsdnsserver $out/bin/tsdnsserver
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = writeScript "update-teampeak-server" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl gnugrep gnused jq pup
+
+    set -eu -o pipefail
+
+    version=$( \
+      curl https://www.teamspeak.com/en/downloads/ \
+        | pup "#server .linux .version json{}" \
+        | jq -r ".[0].text"
+    )
+
+    versionOld=$(nix-instantiate --eval --strict -A "teamspeak_server.version")
+
+    nixFile=pkgs/applications/networking/instant-messengers/teamspeak/server.nix
+
+    update-source-version teamspeak_server "$version" --system=i686-linux
+
+    sed -i -e "s/version = \"$version\";/version = $versionOld;/" "$nixFile"
+
+    update-source-version teamspeak_server "$version" --system=x86_64-linux
+  '';
+
+  meta = with lib; {
+    description = "TeamSpeak voice communication server";
+    homepage = "https://teamspeak.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.teamspeak;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [
+      arobyn
+      gerschtli
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1cb8bb1c5e18..6bcb8accc350 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15253,9 +15253,6 @@ with pkgs;
 
   tamgamp.lv2 = callPackage ../applications/audio/tamgamp.lv2 { };
 
-  teamspeak6-client = callPackage ../applications/networking/instant-messengers/teamspeak/client6.nix { };
-  teamspeak_server = callPackage ../applications/networking/instant-messengers/teamspeak/server.nix { };
-
   telegram-desktop = kdePackages.callPackage ../applications/networking/instant-messengers/telegram/telegram-desktop {
     stdenv = if stdenv.hostPlatform.isDarwin
       then llvmPackages_19.stdenv
