From: "angel" <120730895+iam-angel-val@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teamspeak-client: 5.0.0-beta77 -> 6.0.0-beta2
Date: Sun, 26 Jan 2025 06:33:53 +0000
Message-ID: <376896.patch.cf582f36e27e@nixpkgs.nixlore.dev>
In-Reply-To: <376896@nixpkgs.nixlore.dev>
References: <376896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376896/commits/cf582f36e27e7118c2c2d99456f8ae91d77649c8
X-GitHub-Login: iam-angel-val
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/teamspeak/client5.nix  | 115 -----------------
 .../instant-messengers/teamspeak/client6.nix  | 117 ++++++++++++++++++
 2 files changed, 117 insertions(+), 115 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/teamspeak/client5.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/teamspeak/client6.nix

diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client5.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client5.nix
deleted file mode 100644
index 12ca1e63b998..000000000000
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client5.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  stdenv,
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
-  xorg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "teamspeak5-client";
-  version = "5.0.0-beta77";
-
-  src = fetchurl {
-    # check https://teamspeak.com/en/downloads/#ts5 for version and checksum
-    url = "https://files.teamspeak-services.com/pre_releases/client/${version}/teamspeak-client.tar.gz";
-    sha256 = "6f3bf97b120d3c799cefc90c448e45836708a826d7caa07ad32b5c868eb9181b";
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
-      icon = pname;
-      desktopName = pname;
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
-    mkdir -p $out/bin $out/share/${pname} $out/share/icons/hicolor/64x64/apps/
-
-    cp -a * $out/share/${pname}
-    cp logo-256.png $out/share/icons/hicolor/64x64/apps/${pname}.png
-
-    makeWrapper $out/share/${pname}/TeamSpeak $out/bin/TeamSpeak \
-      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ udev ]}"
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "TeamSpeak voice communication tool (beta version)";
-    homepage = "https://teamspeak.com/";
-    license = {
-      fullName = "Teamspeak client license";
-      url = "https://www.teamspeak.com/en/privacy-and-terms/";
-      free = false;
-    };
-    maintainers = with maintainers; [ jojosch ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
new file mode 100644
index 000000000000..3d77f781d2ad
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client6.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  stdenv,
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
+  libGL,
+  nss,
+  udev,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "teamspeak6-client";
+  version = "6.0.0-beta2";
+
+  src = fetchurl {
+    # check https://teamspeak.com/en/downloads/#ts5 for version and checksum
+    url = "https://files.teamspeak-services.com/pre_releases/client/${version}/teamspeak-client.tar.gz";
+    sha256 = "de334fbf7b90d91ced475a785d034b520e4856bbd6fdd71db6a5dd88624a552b";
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
+      icon = pname;
+      desktopName = pname;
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
+    mkdir -p $out/bin $out/share/${pname} $out/share/icons/hicolor/64x64/apps/
+
+    cp -a * $out/share/${pname}
+    cp logo-256.png $out/share/icons/hicolor/64x64/apps/${pname}.png
+
+    makeWrapper $out/share/${pname}/TeamSpeak $out/bin/TeamSpeak \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ udev libGL ]}"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "TeamSpeak voice communication tool (beta version)";
+    homepage = "https://teamspeak.com/";
+    license = {
+      fullName = "Teamspeak client license";
+      url = "https://www.teamspeak.com/en/privacy-and-terms/";
+      free = false;
+    };
+    maintainers = with maintainers; [ jojosch ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
