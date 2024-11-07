From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] teamspeak3: rename from teamspeak_client
Date: Thu, 07 Nov 2024 07:24:08 +0000
Message-ID: <354161.patch.4d98fc18e856@nixpkgs.nixlore.dev>
In-Reply-To: <354161@nixpkgs.nixlore.dev>
References: <354161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354161/commits/4d98fc18e856b3776af9e9d08b9bd1f49323bdde
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what people would be looking for when searching for "teamspeak".

Barely anyone will need the server and those who do will likely explicitly look
for the server rather than just "teamspeak".

teamspeak_server should probably be renamed to teamspeak3-server.
---
 .../instant-messengers/teamspeak/client.nix   | 147 ------------------
 pkgs/by-name/te/teamspeak3/package.nix        | 147 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   1 -
 4 files changed, 148 insertions(+), 148 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/teamspeak/client.nix
 create mode 100644 pkgs/by-name/te/teamspeak3/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
deleted file mode 100644
index 17643f0a4ee6..000000000000
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchzip,
-  makeDesktopItem,
-  glib,
-  qt5,
-  libsForQt5,
-  xkeyboard_config,
-  perl,
-  libcxx,
-  autoPatchelfHook,
-  copyDesktopItems,
-}:
-
-let
-  arch = "amd64";
-
-  pluginsdk = fetchzip {
-    url = "https://files.teamspeak-services.com/releases/sdk/3.3.1/ts_sdk_3.3.1.zip";
-    hash = "sha256-wx4pBZHpFPoNvEe4xYE80KnXGVda9XcX35ho4R8QxrQ=";
-  };
-in
-
-stdenv.mkDerivation rec {
-  pname = "teamspeak-client";
-
-  version = "3.6.2";
-
-  src = fetchurl {
-    url = "https://files.teamspeak-services.com/releases/client/${version}/TeamSpeak3-Client-linux_${arch}-${version}.run";
-    hash = "sha256-WfEQQ4lxoj+QSnAOfdCoEc+Z1Oa5dbo6pFli1DsAZCI=";
-  };
-
-  nativeBuildInputs = [
-    perl # Installer script needs `shasum`
-    qt5.wrapQtAppsHook
-    autoPatchelfHook
-    copyDesktopItems
-  ];
-
-  buildInputs =
-    [
-      libsForQt5.quazip
-      glib
-      libcxx
-    ]
-    ++ (with qt5; [
-      qtbase
-      qtwebengine
-      qtwebchannel
-      qtwebsockets
-      qtsvg
-    ]);
-
-  # This runs the installer script. If it gets stuck, run it with -x.
-  # If it then gets stuck at something like:
-  #
-  # ++ exec
-  # + PAGER_PATH=
-  #
-  # it's looking for a dependency and didn't find it. Check the script and make
-  # sure the dep is in nativeBuildInputs.
-  unpackPhase = ''
-    runHook preUnpack
-
-    # Run the installer script non-interactively
-    echo -e '\ny' | PAGER=cat sh -e $src
-
-    mv TeamSpeak3-Client-linux_${arch}/* .
-
-    runHook postUnpack
-  '';
-
-  patchPhase = ''
-    runHook prePatch
-
-    # Delete unecessary libraries - these are provided by nixos.
-    find . -\( -name '*.so' -or -name '*.so.*' -\) -print0 | xargs -0 rm # I hate find.
-
-    rm QtWebEngineProcess
-    rm qt.conf
-
-    mv ts3client_linux_${arch} ts3client
-
-    # Our libquazip's so name has this suffix and there is no symlink
-    patchelf --replace-needed libquazip.so libquazip1-qt5.so ts3client error_report
-
-    runHook postPatch
-  '';
-
-  dontConfigure = true;
-  dontBuild = true;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "teamspeak";
-      exec = "ts3client";
-      icon = "teamspeak";
-      comment = "The TeamSpeak voice communication tool";
-      desktopName = "TeamSpeak";
-      genericName = "TeamSpeak";
-      categories = [ "Network" ];
-    })
-  ];
-
-  qtWrapperArgs = [
-    # wayland is currently broken, remove when TS3 fixes that
-    "--set QT_QPA_PLATFORM xcb"
-    "--set NIX_REDIRECTS /usr/share/X11/xkb=${xkeyboard_config}/share/X11/xkb"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt/teamspeak
-    mv * $out/opt/teamspeak/
-
-    # Grab the desktop icon from the plugin sdk
-    install ${pluginsdk}/doc/_static/logo.png -D $out/share/icons/hicolor/64x64/apps/teamspeak.png
-
-    mkdir -p $out/bin/
-    ln -s $out/opt/teamspeak/ts3client $out/bin/ts3client
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "TeamSpeak voice communication tool";
-    homepage = "https://teamspeak.com/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = {
-      # See distribution-permit.txt for a confirmation that nixpkgs is allowed to distribute TeamSpeak.
-      fullName = "Teamspeak client license";
-      url = "https://www.teamspeak.com/en/privacy-and-terms/";
-      free = false;
-    };
-    maintainers = with maintainers; [
-      lhvwb
-      lukegb
-      atemu
-    ];
-    mainProgram = "ts3client";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/te/teamspeak3/package.nix b/pkgs/by-name/te/teamspeak3/package.nix
new file mode 100644
index 000000000000..42bf8a65029d
--- /dev/null
+++ b/pkgs/by-name/te/teamspeak3/package.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchzip,
+  makeDesktopItem,
+  glib,
+  qt5,
+  libsForQt5,
+  xkeyboard_config,
+  perl,
+  libcxx,
+  autoPatchelfHook,
+  copyDesktopItems,
+}:
+
+let
+  arch = "amd64";
+
+  pluginsdk = fetchzip {
+    url = "https://files.teamspeak-services.com/releases/sdk/3.3.1/ts_sdk_3.3.1.zip";
+    hash = "sha256-wx4pBZHpFPoNvEe4xYE80KnXGVda9XcX35ho4R8QxrQ=";
+  };
+in
+
+stdenv.mkDerivation rec {
+  pname = "teamspeak3";
+
+  version = "3.6.2";
+
+  src = fetchurl {
+    url = "https://files.teamspeak-services.com/releases/client/${version}/TeamSpeak3-Client-linux_${arch}-${version}.run";
+    hash = "sha256-WfEQQ4lxoj+QSnAOfdCoEc+Z1Oa5dbo6pFli1DsAZCI=";
+  };
+
+  nativeBuildInputs = [
+    perl # Installer script needs `shasum`
+    qt5.wrapQtAppsHook
+    autoPatchelfHook
+    copyDesktopItems
+  ];
+
+  buildInputs =
+    [
+      libsForQt5.quazip
+      glib
+      libcxx
+    ]
+    ++ (with qt5; [
+      qtbase
+      qtwebengine
+      qtwebchannel
+      qtwebsockets
+      qtsvg
+    ]);
+
+  # This runs the installer script. If it gets stuck, run it with -x.
+  # If it then gets stuck at something like:
+  #
+  # ++ exec
+  # + PAGER_PATH=
+  #
+  # it's looking for a dependency and didn't find it. Check the script and make
+  # sure the dep is in nativeBuildInputs.
+  unpackPhase = ''
+    runHook preUnpack
+
+    # Run the installer script non-interactively
+    echo -e '\ny' | PAGER=cat sh -e $src
+
+    mv TeamSpeak3-Client-linux_${arch}/* .
+
+    runHook postUnpack
+  '';
+
+  patchPhase = ''
+    runHook prePatch
+
+    # Delete unecessary libraries - these are provided by nixos.
+    find . -\( -name '*.so' -or -name '*.so.*' -\) -print0 | xargs -0 rm # I hate find.
+
+    rm QtWebEngineProcess
+    rm qt.conf
+
+    mv ts3client_linux_${arch} ts3client
+
+    # Our libquazip's so name has this suffix and there is no symlink
+    patchelf --replace-needed libquazip.so libquazip1-qt5.so ts3client error_report
+
+    runHook postPatch
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "teamspeak";
+      exec = "ts3client";
+      icon = "teamspeak";
+      comment = "The TeamSpeak voice communication tool";
+      desktopName = "TeamSpeak";
+      genericName = "TeamSpeak";
+      categories = [ "Network" ];
+    })
+  ];
+
+  qtWrapperArgs = [
+    # wayland is currently broken, remove when TS3 fixes that
+    "--set QT_QPA_PLATFORM xcb"
+    "--set NIX_REDIRECTS /usr/share/X11/xkb=${xkeyboard_config}/share/X11/xkb"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/teamspeak
+    mv * $out/opt/teamspeak/
+
+    # Grab the desktop icon from the plugin sdk
+    install ${pluginsdk}/doc/_static/logo.png -D $out/share/icons/hicolor/64x64/apps/teamspeak.png
+
+    mkdir -p $out/bin/
+    ln -s $out/opt/teamspeak/ts3client $out/bin/ts3client
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "TeamSpeak voice communication tool";
+    homepage = "https://teamspeak.com/";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = {
+      # See distribution-permit.txt for a confirmation that nixpkgs is allowed to distribute TeamSpeak.
+      fullName = "Teamspeak client license";
+      url = "https://www.teamspeak.com/en/privacy-and-terms/";
+      free = false;
+    };
+    maintainers = with maintainers; [
+      lhvwb
+      lukegb
+      atemu
+    ];
+    mainProgram = "ts3client";
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index cd0b0dffff68..b3369ae32820 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1184,6 +1184,7 @@ mapAliases {
   tclx = tclPackages.tclx; # Added 2024-10-02
   tdesktop = telegram-desktop; # Added 2023-04-07
   tdom = tclPackages.tdom; # Added 2024-10-02
+  teamspeak_client = teamspeak3; # Added 2024-11-07
   teck-programmer = throw "teck-programmer was removed because it was broken and unmaintained"; # added 2024-08-23
   teleport_13 = throw "teleport 13 has been removed as it is EOL. Please upgrade to Teleport 14 or later"; # Added 2024-05-26
   teleport_14 = throw "teleport 14 has been removed as it is EOL. Please upgrade to Teleport 15 or later"; # Added 2024-10-18
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3226511390c..a2c821712fa2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16087,7 +16087,6 @@ with pkgs;
 
   tamgamp.lv2 = callPackage ../applications/audio/tamgamp.lv2 { };
 
-  teamspeak_client = libsForQt5.callPackage ../applications/networking/instant-messengers/teamspeak/client.nix { };
   teamspeak5_client = callPackage ../applications/networking/instant-messengers/teamspeak/client5.nix { };
   teamspeak_server = callPackage ../applications/networking/instant-messengers/teamspeak/server.nix { };
 
