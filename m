From: "M-Gregoire" <gregoire@martinache.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] feat: Add catchuptvandmore and dependencies
Date: Sun, 22 Oct 2023 09:14:32 +0000
Message-ID: <262693.patch.902a7ac0e504@nixpkgs.nixlore.dev>
In-Reply-To: <262693@nixpkgs.nixlore.dev>
References: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693/commits/902a7ac0e50442a909a4f1c832a6cc6e7fbb9586
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../addons/backports-zoneinfo/default.nix     |  23 ++
 .../catchuptvandmore-images/default.nix       |  22 ++
 .../kodi/addons/catchuptvandmore/default.nix  |  38 +++
 .../video/kodi/addons/codequick/default.nix   |  24 ++
 .../video/kodi/addons/htmlement/default.nix   |  20 ++
 .../video/kodi/addons/pyqrcode/default.nix    |  20 ++
 .../video/kodi/addons/pytz/default.nix        |  21 ++
 .../video/kodi/addons/tzdata/default.nix      |  20 ++
 .../video/kodi/addons/tzlocal/default.nix     |  24 ++
 .../video/kodi/addons/youtube-dl/default.nix  |  24 ++
 pkgs/top-level/kodi-packages.nix              | 276 +++++++++++-------
 11 files changed, 412 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/catchuptvandmore-images/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/codequick/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/htmlement/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/pyqrcode/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/pytz/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/tzdata/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/tzlocal/default.nix
 create mode 100644 pkgs/applications/video/kodi/addons/youtube-dl/default.nix

diff --git a/pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix b/pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix
new file mode 100644
index 000000000000..b0d5febae792
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/backports-zoneinfo/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript, tzdata }:
+
+buildKodiAddon rec {
+  pname = "backports-zoneinfo";
+  namespace = "script.module.backports.zoneinfo";
+  version = "0.2.1";
+
+  src = fetchzip {
+    url =
+      "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-vvW8HUeRJ+gJorkrqQRx3SLl98MB0fVtDJe4D+FpnAs=";
+  };
+
+  propagatedBuildInputs = [ tzdata ];
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/backports.zoneinfo/";
+    description =
+      "Reference implementation for the proposed standard library module zoneinfo";
+    license = licenses.asl20;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/catchuptvandmore-images/default.nix b/pkgs/applications/video/kodi/addons/catchuptvandmore-images/default.nix
new file mode 100644
index 000000000000..811e7cf48527
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/catchuptvandmore-images/default.nix
@@ -0,0 +1,22 @@
+{ lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript }:
+
+buildKodiAddon rec {
+  pname = "catchuptvandmore-images";
+  namespace = "resource.images.catchuptvandmore";
+  version = "1.0.22";
+
+  src = fetchFromGitHub {
+    owner = "Catch-up-TV-and-More";
+    repo = "resource.images.catchuptvandmore";
+    rev = "3a042bf42309dc5371de989584a63a58385cfc6e";
+    hash = "sha256-7bPuzRW7exvUvxxoDCLnBw9wrUUfDqKgRQy3Z5rrtwQ=";
+  };
+
+  meta = with lib; {
+    homepage =
+      "https://github.com/Catch-up-TV-and-More/resource.images.catchuptvandmore";
+    description = "Catch-up TV & More channel logos and artwork";
+    license = licenses.mit;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix b/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
new file mode 100644
index 000000000000..5708f1b488a3
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/catchuptvandmore/default.nix
@@ -0,0 +1,38 @@
+{ lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript, requests
+, inputstreamhelper, kodi-six, six, youtube-dl, codequick, pytz, pyqrcode
+, tzlocal, future, catchuptvandmore-images }:
+
+buildKodiAddon rec {
+  pname = "catchuptvandmore";
+  namespace = "plugin.video.catchuptvandmore";
+  version = "v0.2.38";
+
+  src = fetchFromGitHub {
+    owner = "Catch-up-TV-and-More";
+    repo = "plugin.video.catchuptvandmore";
+    rev = "9ffa2aa80a9d4f8cbfd3b37ee6bf287487a9d280";
+    hash = "sha256-ayQaV1m0AllGpZjAD1NyttbrLdiZlwi1HWXhMpKcNug=";
+  };
+
+  propagatedBuildInputs = [
+    pyqrcode
+    pytz
+    requests
+    inputstreamhelper
+    kodi-six
+    six
+    youtube-dl
+    codequick
+    tzlocal
+    future
+    catchuptvandmore-images
+  ];
+
+  meta = with lib; {
+    homepage =
+      "https://github.com/Catch-up-TV-and-More/plugin.video.catchuptvandmore";
+    description = "Replay, Live TV and websites videos addon for Kodi";
+    license = licenses.gpl2;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/codequick/default.nix b/pkgs/applications/video/kodi/addons/codequick/default.nix
new file mode 100644
index 000000000000..9f755216c8c8
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/codequick/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript, youtube-dl, requests
+, htmlement }:
+
+buildKodiAddon rec {
+  pname = "codequick";
+  namespace = "script.module.codequick";
+  version = "v1.0.3";
+
+  src = fetchFromGitHub {
+    owner = "willforde";
+    repo = "script.module.codequick";
+    rev = "eda621dcde7170432849aab7f54279288d9a08c9";
+    hash = "sha256-Rr9VYWrwn1RrCcQ0UdgOnQOoIrdB52JJ0pR4VI7dSAg=";
+  };
+
+  propagatedBuildInputs = [ youtube-dl requests ];
+
+  meta = with lib; {
+    homepage = "https://github.com/willforde/script.module.codequick/";
+    description = "Kodi addon framework";
+    license = licenses.gpl2;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/htmlement/default.nix b/pkgs/applications/video/kodi/addons/htmlement/default.nix
new file mode 100644
index 000000000000..c169c0f24f03
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/htmlement/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript }:
+
+buildKodiAddon rec {
+  pname = "htmlement";
+  namespace = "script.module.htmlement";
+  version = "1.0.0+matrix.1";
+
+  src = fetchzip {
+    url =
+      "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-CCCPAEB39dWpNsgoBqCKpLLXmqBI/v0wnnbCTRhYGzE=";
+  };
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/htmlement/";
+    description = "Pure-Python HTML parser with ElementTree XPath support.";
+    license = licenses.mit;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/pyqrcode/default.nix b/pkgs/applications/video/kodi/addons/pyqrcode/default.nix
new file mode 100644
index 000000000000..eb352a9469a1
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/pyqrcode/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript }:
+
+buildKodiAddon rec {
+  pname = "pyqrcode";
+  namespace = "script.module.pyqrcode";
+  version = "1.2.1+matrix.4";
+
+  src = fetchzip {
+    url =
+      "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-amqEdEu3gXlshWBzCXBE7myjaVB9fLBwA91YHadoIFg=";
+  };
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/PyQRCode/";
+    description = "Python 3 module to generate QR Codes";
+    license = licenses.bsd3;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/pytz/default.nix b/pkgs/applications/video/kodi/addons/pytz/default.nix
new file mode 100644
index 000000000000..25266f938e0b
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/pytz/default.nix
@@ -0,0 +1,21 @@
+{ lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript }:
+
+buildKodiAddon rec {
+  pname = "pytz";
+  namespace = "script.module.pytz";
+  version = "v2014.2";
+
+  src = fetchFromGitHub {
+    owner = "powlo";
+    repo = "script.module.pytz";
+    rev = "0057604553d205b0cb586f646f92673efce7e7b7";
+    hash = "sha256-NEMlBgeX2ignIGo21BzkN8QYdyYzUUwY3Tko9fY8xow=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/powlo/script.module.pytz";
+    description = "XBMC script wrapper around pytz";
+    license = licenses.mit;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/tzdata/default.nix b/pkgs/applications/video/kodi/addons/tzdata/default.nix
new file mode 100644
index 000000000000..1fd7b7d72a49
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/tzdata/default.nix
@@ -0,0 +1,20 @@
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript }:
+
+buildKodiAddon rec {
+  pname = "tzdata";
+  namespace = "script.module.tzdata";
+  version = "2023.3.0+matrix.1";
+
+  src = fetchzip {
+    url =
+      "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-GnoFw7l8l/mYqvPO5TJSPy6TyTicGT36wFr54v8oAmY=";
+  };
+
+  meta = with lib; {
+    homepage = "https://pypi.org/project/tzdata/";
+    description = "Python package wrapping the IANA time zone database";
+    license = licenses.asl20;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/tzlocal/default.nix b/pkgs/applications/video/kodi/addons/tzlocal/default.nix
new file mode 100644
index 000000000000..85460569bb3f
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/tzlocal/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildKodiAddon, fetchzip, addonUpdateScript, tzdata, backports-zoneinfo
+}:
+
+buildKodiAddon rec {
+  pname = "tzlocal";
+  namespace = "script.module.tzlocal";
+  version = "5.0.1";
+
+  src = fetchzip {
+    url =
+      "https://mirrors.kodi.tv/addons/nexus/${namespace}/${namespace}-${version}.zip";
+    sha256 = "sha256-hYpatEV62sBO59qSlVx0GeUhWFs4M5IVlxo6zQ76FG4=";
+  };
+
+  propagatedBuildInputs = [ tzdata backports-zoneinfo ];
+
+  meta = with lib; {
+    homepage = "https://github.com/regebro/tzlocal";
+    description =
+      "A Python module that tries to figure out what your local timezone is";
+    license = licenses.mit;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/applications/video/kodi/addons/youtube-dl/default.nix b/pkgs/applications/video/kodi/addons/youtube-dl/default.nix
new file mode 100644
index 000000000000..24b9537fee6e
--- /dev/null
+++ b/pkgs/applications/video/kodi/addons/youtube-dl/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildKodiAddon, fetchFromGitHub, addonUpdateScript, kodi-six, signals }:
+
+buildKodiAddon rec {
+  pname = "youtube-dl";
+  namespace = "script.module.youtube.dl";
+  version = "23.910.0";
+
+  src = fetchFromGitHub {
+    owner = "Catch-up-TV-and-More";
+    repo = "script.module.youtube.dl";
+    rev = "b07df66d4da918ef13730deb09fb02376d00b46a";
+    hash = "sha256-e3JUsyu3NB0DsOsEMy5fJ+VZVb+YIOMf8320AGv5Wno=";
+  };
+
+  propagatedBuildInputs = [ signals kodi-six ];
+
+  meta = with lib; {
+    homepage =
+      "https://github.com/Catch-up-TV-and-More/script.module.youtube.dl";
+    description = "Access to youtube-dl stream extraction in an XBMC module";
+    license = licenses.gpl2;
+    maintainers = teams.kodi.members;
+  };
+}
diff --git a/pkgs/top-level/kodi-packages.nix b/pkgs/top-level/kodi-packages.nix
index edf5349f8281..311db65cd1b6 100644
--- a/pkgs/top-level/kodi-packages.nix
+++ b/pkgs/top-level/kodi-packages.nix
@@ -3,188 +3,264 @@
 with lib;
 
 let
-  inherit (libretro) fuse genesis-plus-gx mgba nestopia snes9x twenty-fortyeight;
-in
+  inherit (libretro)
+    fuse genesis-plus-gx mgba nestopia snes9x twenty-fortyeight;
 
-let self = rec {
+in let
+  self = rec {
 
-  addonDir = "/share/kodi/addons";
-  rel = "Nexus";
+    addonDir = "/share/kodi/addons";
+    rel = "Nexus";
 
-  callPackage = newScope self;
+    callPackage = newScope self;
 
-  inherit kodi;
+    inherit kodi;
 
-  # Convert derivation to a kodi module. Stolen from ../../../top-level/python-packages.nix
-  toKodiAddon = drv: drv.overrideAttrs (oldAttrs: {
-    # Use passthru in order to prevent rebuilds when possible.
-    passthru = (oldAttrs.passthru or {}) // {
-      kodiAddonFor = kodi;
-      requiredKodiAddons = requiredKodiAddons drv.propagatedBuildInputs;
-    };
-  });
+    # Convert derivation to a kodi module. Stolen from ../../../top-level/python-packages.nix
+    toKodiAddon = drv:
+      drv.overrideAttrs (oldAttrs: {
+        # Use passthru in order to prevent rebuilds when possible.
+        passthru = (oldAttrs.passthru or { }) // {
+          kodiAddonFor = kodi;
+          requiredKodiAddons = requiredKodiAddons drv.propagatedBuildInputs;
+        };
+      });
 
-  # Check whether a derivation provides a Kodi addon.
-  hasKodiAddon = drv: drv ? kodiAddonFor && drv.kodiAddonFor == kodi;
+    # Check whether a derivation provides a Kodi addon.
+    hasKodiAddon = drv: drv ? kodiAddonFor && drv.kodiAddonFor == kodi;
 
-  # Get list of required Kodi addons given a list of derivations.
-  requiredKodiAddons = drvs:
-    let
-      modules = filter hasKodiAddon drvs;
-    in
-      unique (modules ++ concatLists (catAttrs "requiredKodiAddons" modules));
+    # Get list of required Kodi addons given a list of derivations.
+    requiredKodiAddons = drvs:
+      let modules = filter hasKodiAddon drvs;
+      in unique
+      (modules ++ concatLists (catAttrs "requiredKodiAddons" modules));
 
-  # package update scripts
+    # package update scripts
 
-  addonUpdateScript = callPackage ../applications/video/kodi/addons/addon-update-script { };
+    addonUpdateScript =
+      callPackage ../applications/video/kodi/addons/addon-update-script { };
 
-  # package builders
+    # package builders
 
-  buildKodiAddon = callPackage ../applications/video/kodi/build-kodi-addon.nix { };
+    buildKodiAddon =
+      callPackage ../applications/video/kodi/build-kodi-addon.nix { };
 
-  buildKodiBinaryAddon = callPackage ../applications/video/kodi/build-kodi-binary-addon.nix { };
+    buildKodiBinaryAddon =
+      callPackage ../applications/video/kodi/build-kodi-binary-addon.nix { };
 
-  # regular packages
+    # regular packages
 
-  kodi-platform = callPackage ../applications/video/kodi/addons/kodi-platform { };
+    kodi-platform =
+      callPackage ../applications/video/kodi/addons/kodi-platform { };
 
-  # addon packages
+    # addon packages
 
-  a4ksubtitles = callPackage ../applications/video/kodi/addons/a4ksubtitles { };
+    a4ksubtitles =
+      callPackage ../applications/video/kodi/addons/a4ksubtitles { };
 
-  arteplussept = callPackage ../applications/video/kodi/addons/arteplussept { };
+    arteplussept =
+      callPackage ../applications/video/kodi/addons/arteplussept { };
 
-  controller-topology-project = callPackage ../applications/video/kodi/addons/controller-topology-project { };
+    controller-topology-project =
+      callPackage ../applications/video/kodi/addons/controller-topology-project
+      { };
 
-  iagl = callPackage ../applications/video/kodi/addons/iagl { };
+    catchuptvandmore =
+      callPackage ../applications/video/kodi/addons/catchuptvandmore { };
 
-  invidious = callPackage ../applications/video/kodi/addons/invidious { };
+    iagl = callPackage ../applications/video/kodi/addons/iagl { };
 
-  libretro = callPackage ../applications/video/kodi/addons/libretro { };
+    invidious = callPackage ../applications/video/kodi/addons/invidious { };
 
-  libretro-2048 = callPackage ../applications/video/kodi/addons/libretro-2048 { inherit twenty-fortyeight; };
+    libretro = callPackage ../applications/video/kodi/addons/libretro { };
 
-  libretro-fuse = callPackage ../applications/video/kodi/addons/libretro-fuse { inherit fuse; };
+    libretro-2048 =
+      callPackage ../applications/video/kodi/addons/libretro-2048 {
+        inherit twenty-fortyeight;
+      };
 
-  libretro-genplus = callPackage ../applications/video/kodi/addons/libretro-genplus { inherit genesis-plus-gx; };
+    libretro-fuse =
+      callPackage ../applications/video/kodi/addons/libretro-fuse {
+        inherit fuse;
+      };
 
-  libretro-mgba = callPackage ../applications/video/kodi/addons/libretro-mgba { inherit mgba; };
+    libretro-genplus =
+      callPackage ../applications/video/kodi/addons/libretro-genplus {
+        inherit genesis-plus-gx;
+      };
 
-  libretro-nestopia = callPackage ../applications/video/kodi/addons/libretro-nestopia { inherit nestopia; };
+    libretro-mgba =
+      callPackage ../applications/video/kodi/addons/libretro-mgba {
+        inherit mgba;
+      };
 
-  libretro-snes9x = callPackage ../applications/video/kodi/addons/libretro-snes9x { inherit snes9x; };
+    libretro-nestopia =
+      callPackage ../applications/video/kodi/addons/libretro-nestopia {
+        inherit nestopia;
+      };
 
-  jellyfin = callPackage ../applications/video/kodi/addons/jellyfin { };
+    libretro-snes9x =
+      callPackage ../applications/video/kodi/addons/libretro-snes9x {
+        inherit snes9x;
+      };
 
-  joystick = callPackage ../applications/video/kodi/addons/joystick { };
+    jellyfin = callPackage ../applications/video/kodi/addons/jellyfin { };
 
-  keymap = callPackage ../applications/video/kodi/addons/keymap { };
+    joystick = callPackage ../applications/video/kodi/addons/joystick { };
 
-  netflix = callPackage ../applications/video/kodi/addons/netflix { };
+    keymap = callPackage ../applications/video/kodi/addons/keymap { };
 
-  orftvthek = callPackage ../applications/video/kodi/addons/orftvthek { };
+    netflix = callPackage ../applications/video/kodi/addons/netflix { };
 
-  svtplay = callPackage ../applications/video/kodi/addons/svtplay { };
+    orftvthek = callPackage ../applications/video/kodi/addons/orftvthek { };
 
-  steam-controller = callPackage ../applications/video/kodi/addons/steam-controller { };
+    svtplay = callPackage ../applications/video/kodi/addons/svtplay { };
 
-  steam-launcher = callPackage ../applications/video/kodi/addons/steam-launcher { };
+    steam-controller =
+      callPackage ../applications/video/kodi/addons/steam-controller { };
 
-  steam-library = callPackage ../applications/video/kodi/addons/steam-library { };
+    steam-launcher =
+      callPackage ../applications/video/kodi/addons/steam-launcher { };
 
-  pdfreader = callPackage ../applications/video/kodi/addons/pdfreader { };
+    steam-library =
+      callPackage ../applications/video/kodi/addons/steam-library { };
 
-  pvr-hts = callPackage ../applications/video/kodi/addons/pvr-hts { };
+    pdfreader = callPackage ../applications/video/kodi/addons/pdfreader { };
 
-  pvr-hdhomerun = callPackage ../applications/video/kodi/addons/pvr-hdhomerun { };
+    pvr-hts = callPackage ../applications/video/kodi/addons/pvr-hts { };
 
-  pvr-iptvsimple = callPackage ../applications/video/kodi/addons/pvr-iptvsimple { };
+    pvr-hdhomerun =
+      callPackage ../applications/video/kodi/addons/pvr-hdhomerun { };
 
-  osmc-skin = callPackage ../applications/video/kodi/addons/osmc-skin { };
+    pvr-iptvsimple =
+      callPackage ../applications/video/kodi/addons/pvr-iptvsimple { };
 
-  vfs-libarchive = callPackage ../applications/video/kodi/addons/vfs-libarchive { };
+    osmc-skin = callPackage ../applications/video/kodi/addons/osmc-skin { };
 
-  vfs-rar = callPackage ../applications/video/kodi/addons/vfs-rar { };
+    vfs-libarchive =
+      callPackage ../applications/video/kodi/addons/vfs-libarchive { };
 
-  vfs-sftp = callPackage ../applications/video/kodi/addons/vfs-sftp { };
+    vfs-rar = callPackage ../applications/video/kodi/addons/vfs-rar { };
 
-  visualization-fishbmc = callPackage ../applications/video/kodi/addons/visualization-fishbmc { };
+    vfs-sftp = callPackage ../applications/video/kodi/addons/vfs-sftp { };
 
-  visualization-goom = callPackage ../applications/video/kodi/addons/visualization-goom { };
+    visualization-fishbmc =
+      callPackage ../applications/video/kodi/addons/visualization-fishbmc { };
 
-  visualization-matrix = callPackage ../applications/video/kodi/addons/visualization-matrix { };
+    visualization-goom =
+      callPackage ../applications/video/kodi/addons/visualization-goom { };
 
-  visualization-pictureit = callPackage ../applications/video/kodi/addons/visualization-pictureit { };
+    visualization-matrix =
+      callPackage ../applications/video/kodi/addons/visualization-matrix { };
 
-  visualization-projectm = callPackage ../applications/video/kodi/addons/visualization-projectm { };
+    visualization-pictureit =
+      callPackage ../applications/video/kodi/addons/visualization-pictureit { };
 
-  visualization-shadertoy = callPackage ../applications/video/kodi/addons/visualization-shadertoy { };
+    visualization-projectm =
+      callPackage ../applications/video/kodi/addons/visualization-projectm { };
 
-  visualization-spectrum = callPackage ../applications/video/kodi/addons/visualization-spectrum { };
+    visualization-shadertoy =
+      callPackage ../applications/video/kodi/addons/visualization-shadertoy { };
 
-  visualization-starburst = callPackage ../applications/video/kodi/addons/visualization-starburst { };
+    visualization-spectrum =
+      callPackage ../applications/video/kodi/addons/visualization-spectrum { };
 
-  visualization-waveform = callPackage ../applications/video/kodi/addons/visualization-waveform { };
+    visualization-starburst =
+      callPackage ../applications/video/kodi/addons/visualization-starburst { };
 
-  youtube = callPackage ../applications/video/kodi/addons/youtube { };
+    visualization-waveform =
+      callPackage ../applications/video/kodi/addons/visualization-waveform { };
 
-  # addon packages (dependencies)
+    youtube = callPackage ../applications/video/kodi/addons/youtube { };
 
-  archive_tool = callPackage ../applications/video/kodi/addons/archive_tool { };
+    # addon packages (dependencies)
 
-  certifi = callPackage ../applications/video/kodi/addons/certifi { };
+    archive_tool =
+      callPackage ../applications/video/kodi/addons/archive_tool { };
 
-  chardet = callPackage ../applications/video/kodi/addons/chardet { };
+    backports-zoneinfo =
+      callPackage ../applications/video/kodi/addons/backports-zoneinfo { };
 
-  dateutil = callPackage ../applications/video/kodi/addons/dateutil { };
+    catchuptvandmore-images =
+      callPackage ../applications/video/kodi/addons/catchuptvandmore-images { };
 
-  defusedxml = callPackage ../applications/video/kodi/addons/defusedxml { };
+    certifi = callPackage ../applications/video/kodi/addons/certifi { };
+    codequick = callPackage ../applications/video/kodi/addons/codequick { };
 
-  future = callPackage ../applications/video/kodi/addons/future { };
+    chardet = callPackage ../applications/video/kodi/addons/chardet { };
 
-  idna = callPackage ../applications/video/kodi/addons/idna { };
+    dateutil = callPackage ../applications/video/kodi/addons/dateutil { };
 
-  infotagger = callPackage ../applications/video/kodi/addons/infotagger { };
+    defusedxml = callPackage ../applications/video/kodi/addons/defusedxml { };
 
-  inputstream-adaptive = callPackage ../applications/video/kodi/addons/inputstream-adaptive { };
+    future = callPackage ../applications/video/kodi/addons/future { };
 
-  inputstream-ffmpegdirect = callPackage ../applications/video/kodi/addons/inputstream-ffmpegdirect { };
+    htmlement = callPackage ../applications/video/kodi/addons/htmlement { };
 
-  inputstream-rtmp = callPackage ../applications/video/kodi/addons/inputstream-rtmp { };
+    idna = callPackage ../applications/video/kodi/addons/idna { };
 
-  inputstreamhelper = callPackage ../applications/video/kodi/addons/inputstreamhelper { };
+    infotagger = callPackage ../applications/video/kodi/addons/infotagger { };
 
-  kodi-six = callPackage ../applications/video/kodi/addons/kodi-six { };
+    inputstream-adaptive =
+      callPackage ../applications/video/kodi/addons/inputstream-adaptive { };
 
-  myconnpy = callPackage ../applications/video/kodi/addons/myconnpy { };
+    inputstream-ffmpegdirect =
+      callPackage ../applications/video/kodi/addons/inputstream-ffmpegdirect
+      { };
 
-  requests = callPackage ../applications/video/kodi/addons/requests { };
+    inputstream-rtmp =
+      callPackage ../applications/video/kodi/addons/inputstream-rtmp { };
 
-  requests-cache = callPackage ../applications/video/kodi/addons/requests-cache { };
+    inputstreamhelper =
+      callPackage ../applications/video/kodi/addons/inputstreamhelper { };
 
-  routing = callPackage ../applications/video/kodi/addons/routing { };
+    kodi-six = callPackage ../applications/video/kodi/addons/kodi-six { };
 
-  signals = callPackage ../applications/video/kodi/addons/signals { };
+    myconnpy = callPackage ../applications/video/kodi/addons/myconnpy { };
 
-  simplejson = callPackage ../applications/video/kodi/addons/simplejson { };
+    requests = callPackage ../applications/video/kodi/addons/requests { };
 
-  six = callPackage ../applications/video/kodi/addons/six { };
+    pytz = callPackage ../applications/video/kodi/addons/pytz { };
 
-  urllib3 = callPackage ../applications/video/kodi/addons/urllib3 { };
+    pyqrcode = callPackage ../applications/video/kodi/addons/pyqrcode { };
 
-  websocket = callPackage ../applications/video/kodi/addons/websocket { };
+    requests-cache =
+      callPackage ../applications/video/kodi/addons/requests-cache { };
 
-  xbmcswift2 = callPackage ../applications/video/kodi/addons/xbmcswift2 { };
+    routing = callPackage ../applications/video/kodi/addons/routing { };
 
-  typing_extensions = callPackage ../applications/video/kodi/addons/typing_extensions { };
+    signals = callPackage ../applications/video/kodi/addons/signals { };
 
-  arrow = callPackage ../applications/video/kodi/addons/arrow { };
+    simplejson = callPackage ../applications/video/kodi/addons/simplejson { };
 
-  trakt-module = callPackage ../applications/video/kodi/addons/trakt-module { };
+    six = callPackage ../applications/video/kodi/addons/six { };
 
-  trakt = callPackage ../applications/video/kodi/addons/trakt { };
-}; in self // lib.optionalAttrs config.allowAliases {
+    tzdata = callPackage ../applications/video/kodi/addons/tzdata { };
+
+    tzlocal = callPackage ../applications/video/kodi/addons/tzlocal { };
+
+    urllib3 = callPackage ../applications/video/kodi/addons/urllib3 { };
+
+    websocket = callPackage ../applications/video/kodi/addons/websocket { };
+
+    xbmcswift2 = callPackage ../applications/video/kodi/addons/xbmcswift2 { };
+
+    youtube-dl = callPackage ../applications/video/kodi/addons/youtube-dl { };
+
+    typing_extensions =
+      callPackage ../applications/video/kodi/addons/typing_extensions { };
+
+    arrow = callPackage ../applications/video/kodi/addons/arrow { };
+
+    trakt-module =
+      callPackage ../applications/video/kodi/addons/trakt-module { };
+
+    trakt = callPackage ../applications/video/kodi/addons/trakt { };
+  };
+in self // lib.optionalAttrs config.allowAliases {
   # deprecated or renamed packages
 
-  controllers = throw "kodi.packages.controllers has been replaced with kodi.packages.controller-topology-project - a package which contains a large number of controller profiles." { };
+  controllers = throw
+    "kodi.packages.controllers has been replaced with kodi.packages.controller-topology-project - a package which contains a large number of controller profiles."
+    { };
 }
