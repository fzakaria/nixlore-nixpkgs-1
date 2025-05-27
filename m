From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opera: drop
Date: Tue, 27 May 2025 17:56:38 +0000
Message-ID: <411473.patch.1a60edba9933@nixpkgs.nixlore.dev>
In-Reply-To: <411473@nixpkgs.nixlore.dev>
References: <411473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411473/commits/1a60edba99333821558493d4bd2300c71233b21b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The listed maintainer did not touch nixpkgs for at least 6 months.

The package is only updated from time to time only thanks to
the update bot and drive-by committers. This is not a sustainable
way to maintain a security-critical package.

(cherry picked from commit 0fb43b602638cb757ee366d447895f4ba7313f07)
---
 pkgs/by-name/op/opera/package.nix | 147 ------------------------------
 pkgs/top-level/aliases.nix        |   1 +
 2 files changed, 1 insertion(+), 147 deletions(-)
 delete mode 100644 pkgs/by-name/op/opera/package.nix

diff --git a/pkgs/by-name/op/opera/package.nix b/pkgs/by-name/op/opera/package.nix
deleted file mode 100644
index a18655c63acb..000000000000
--- a/pkgs/by-name/op/opera/package.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  alsa-lib,
-  atk,
-  cairo,
-  cups,
-  curl,
-  dbus,
-  dpkg,
-  expat,
-  fetchurl,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  gtk4,
-  lib,
-  libX11,
-  libxcb,
-  libXScrnSaver,
-  libXcomposite,
-  libXcursor,
-  libXdamage,
-  libXext,
-  libXfixes,
-  libXi,
-  libXrandr,
-  libXrender,
-  libXtst,
-  libdrm,
-  libnotify,
-  libpulseaudio,
-  libuuid,
-  libxshmfence,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  stdenv,
-  systemd,
-  at-spi2-atk,
-  at-spi2-core,
-  autoPatchelfHook,
-  wrapGAppsHook3,
-  qt6,
-  proprietaryCodecs ? false,
-  vivaldi-ffmpeg-codecs,
-}:
-
-let
-  mirror = "https://get.geo.opera.com/pub/opera/desktop";
-in
-stdenv.mkDerivation rec {
-  pname = "opera";
-  version = "118.0.5461.60";
-
-  src = fetchurl {
-    url = "${mirror}/${version}/linux/${pname}-stable_${version}_amd64.deb";
-    hash = "sha256-SApVqrMeOrpw9GDMwBgpxMfSgMXJS1YV2bPx+KXBY/4=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    wrapGAppsHook3
-    qt6.wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    curl
-    dbus
-    expat
-    fontconfig.lib
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    libX11
-    libXScrnSaver
-    libXcomposite
-    libXcursor
-    libXdamage
-    libXext
-    libXfixes
-    libXi
-    libXrandr
-    libXrender
-    libXtst
-    libdrm
-    libnotify
-    libuuid
-    libxcb
-    libxshmfence
-    libgbm
-    nspr
-    nss
-    pango
-    (lib.getLib stdenv.cc.cc)
-    qt6.qtbase
-  ];
-
-  runtimeDependencies =
-    [
-      # Works fine without this except there is no sound.
-      libpulseaudio.out
-
-      # This is a little tricky. Without it the app starts then crashes. Then it
-      # brings up the crash report, which also crashes. `strace -f` hints at a
-      # missing libudev.so.0.
-      (lib.getLib systemd)
-
-      # Error at startup:
-      # "Illegal instruction (core dumped)"
-      gtk3
-      gtk4
-    ]
-    ++ lib.optionals proprietaryCodecs [
-      vivaldi-ffmpeg-codecs
-    ];
-
-  dontWrapQtApps = true;
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -r usr $out
-    cp -r usr/share $out/share
-
-    # we already using QT6, autopatchelf wants to patch this as well
-    rm $out/usr/lib/x86_64-linux-gnu/opera/libqt5_shim.so
-    ln -s $out/usr/bin/opera $out/bin/opera
-  '';
-
-  meta = with lib; {
-    homepage = "https://www.opera.com";
-    description = "Faster, safer and smarter web browser";
-    platforms = [ "x86_64-linux" ];
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [ kindrowboat ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ce503e53594d..cde5425e3718 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1409,6 +1409,7 @@ mapAliases {
   opensycl = lib.warnOnInstantiate "'opensycl' has been renamed to 'adaptivecpp'" adaptivecpp; # Added 2024-12-04
   opensyclWithRocm = lib.warnOnInstantiate "'opensyclWithRocm' has been renamed to 'adaptivecppWithRocm'" adaptivecppWithRocm; # Added 2024-12-04
   openvdb_11 = throw "'openvdb_11' has been removed in favor of the latest version'"; # Added 2025-05-03
+  opera = throw "'opera' has been removed due to lack of maintenance in nixpkgs"; # Added 2025-05-19
   orchis = throw "'orchis' has been renamed to/replaced by 'orchis-theme'"; # Converted to throw 2024-10-17
   omping = throw "'omping' has been removed because its upstream has been archived"; # Added 2025-05-10
   onlyoffice-bin = onlyoffice-desktopeditors; # Added 2024-09-20
