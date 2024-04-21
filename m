From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `kdePackages.kio` retains references to `-dev` packages
Date: Sun, 21 Apr 2024 15:58:36 +0000
Message-ID: <305632.c2068103210@nixpkgs.nixlore.dev>
In-Reply-To: <305632@nixpkgs.nixlore.dev>
References: <305632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305632#issuecomment-2068103210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I achieved the following nix diff-closures with the diff:

```diff
diff --git a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
index 2d858055693c..57c2243775b7 100644
--- a/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/wrap-qt-apps-hook.sh
@@ -25,7 +25,7 @@ qtHostPathHook()
         fi

         local pluginDir="$1/${qtPluginPrefix:?}"
-        if [ -d "$pluginDir" ]; then
+        if [ -d "$pluginDir" ] && ! [ $(ls "$pluginDir"/*) != "$pluginDir/designer" ]; then
             qtWrapperArgs+=(--prefix QT_PLUGIN_PATH : "$pluginDir")
         fi

```

```
/nix/store/gz1cvd5kjv80fzikqxdawrrhnd81z189-nix-2.20.5/bin/nix --extra-experimental-features nix-command store diff-closures /run/current-system /nix/store/7ad4csr87wyfhc65h282az6j6h40q2j4-nixos-system-magnesium-24.05
attica: -137.7 KiB
bluedevil: -8.0 KiB
dolphin: -8.0 KiB
drkonqi: -32.0 KiB
frameworkintegration: -8.0 KiB
gpgme: -461.5 KiB
gwenview: -8.0 KiB
kate: -8.0 KiB
kauth: -73.6 KiB
kbookmarks: -60.5 KiB
kcmutils: -94.6 KiB
kcodecs: -62.2 KiB
kcolorscheme: -44.1 KiB
kcompletion: -157.4 KiB
kconfig: -220.0 KiB
kconfigwidgets: -135.7 KiB
kcoreaddons: -314.3 KiB
kcrash: -20.2 KiB
kdbusaddons: -33.7 KiB
kde-cli-tools: -88.0 KiB
kdeconnect-kde: -28.0 KiB
kglobalaccel: -31.3 KiB
kguiaddons: -78.0 KiB
khelpcenter: -16.0 KiB
kiconthemes: -120.3 KiB
kinfocenter: -8.0 KiB
kio: -811.9 KiB
kirigami: -139.1 KiB
kitemviews: -121.5 KiB
kjobwidgets: -36.4 KiB
knewstuff: -146.5 KiB
knotifications: -49.2 KiB
konsole: -8.0 KiB
kpackage: -48.3 KiB
kservice: -65.0 KiB
ksystemstats: -8.0 KiB
ktextwidgets: -142.6 KiB
kwallet: -35.7 KiB
kwalletmanager: -8.0 KiB
kwidgetsaddons: -788.7 KiB
kwin: -20.0 KiB
kwindowsystem: -210.9 KiB
kxmlgui: -235.4 KiB
libXdmcp: -8.2 KiB
libassuan: -37.1 KiB
libdatrie: -46.8 KiB
libepoxy: -1628.8 KiB
libgpg-error: -267.7 KiB
libproxy: -16.6 KiB
libselinux: -621.6 KiB
libsepol: -226.9 KiB
libthai: -55.8 KiB
liburcu: -395.6 KiB
lksctp-tools: 1.0.17 → ∅, -362.4 KiB
lttng-ust: -225.9 KiB
mariadb-connector-odbc: 3.1.20 → ∅, -940.2 KiB
md4c: -51.4 KiB
pcre: -169.6 KiB
phonon: -486.9 KiB
plasma-desktop: -88.0 KiB
plasma-wayland-protocols: 1.12.0 → ∅, -196.1 KiB
plasma-workspace: -140.0 KiB
polkit-qt: -93.5 KiB
powerdevil: -40.0 KiB
psqlodbc: 10.01.0000 → ∅, -1129.1 KiB
pth: 2.0.7 → ∅, -176.1 KiB
qqc2-breeze-style: -25.8 KiB
qtbase: -50.9 KiB
qtdeclarative: -94.8 KiB
solid: -100.2 KiB
sonnet: -94.7 KiB
sqlite-connector-odbc: 0.9993 → ∅, -338.4 KiB
syndication: -129.3 KiB
systemd: -195.7 KiB
util-linux: -238.7 KiB
vulkan-headers: 1.3.280.0 → ∅, -26573.5 KiB
vulkan-loader: -9.6 KiB
zstd: -214.3 KiB
```

The patch is not perfect but maybe a starting point?
