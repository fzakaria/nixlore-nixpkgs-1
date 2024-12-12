From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] home-assistant-custom-lovelace-modules: set up autocalling
Date: Thu, 12 Dec 2024 02:15:57 +0000
Message-ID: <364426.patch.0add05081f33@nixpkgs.nixlore.dev>
In-Reply-To: <364426@nixpkgs.nixlore.dev>
References: <364426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364426/commits/0add05081f3319ada88a52bfb7b1c28ae0dcdc4e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apexcharts-card/default.nix               | 37 -----------
 .../apexcharts-card/package.nix               | 37 +++++++++++
 .../atomic-calendar-revive/default.nix        | 56 -----------------
 .../atomic-calendar-revive/package.nix        | 56 +++++++++++++++++
 .../bubble-card/default.nix                   | 37 -----------
 .../bubble-card/package.nix                   | 37 +++++++++++
 .../button-card/default.nix                   | 53 ----------------
 .../button-card/package.nix                   | 53 ++++++++++++++++
 .../card-mod/default.nix                      | 38 ------------
 .../card-mod/package.nix                      | 38 ++++++++++++
 .../decluttering-card/default.nix             | 37 -----------
 .../decluttering-card/package.nix             | 37 +++++++++++
 .../custom-lovelace-modules/default.nix       | 52 ----------------
 .../hourly-weather/default.nix                | 38 ------------
 .../hourly-weather/package.nix                | 38 ++++++++++++
 .../lg-webos-remote-control/default.nix       | 38 ------------
 .../lg-webos-remote-control/package.nix       | 38 ++++++++++++
 .../light-entity-card/default.nix             | 40 ------------
 .../light-entity-card/package.nix             | 40 ++++++++++++
 .../mini-graph-card/default.nix               | 38 ------------
 .../mini-graph-card/package.nix               | 38 ++++++++++++
 .../mini-media-player/default.nix             | 38 ------------
 .../mini-media-player/package.nix             | 38 ++++++++++++
 .../multiple-entity-row/default.nix           | 52 ----------------
 .../multiple-entity-row/package.nix           | 52 ++++++++++++++++
 .../mushroom/default.nix                      | 36 -----------
 .../mushroom/package.nix                      | 36 +++++++++++
 .../rmv-card/default.nix                      | 39 ------------
 .../rmv-card/package.nix                      | 39 ++++++++++++
 .../sankey-chart/default.nix                  | 37 -----------
 .../sankey-chart/package.nix                  | 37 +++++++++++
 .../template-entity-row/default.nix           | 37 -----------
 .../template-entity-row/package.nix           | 37 +++++++++++
 .../universal-remote-card/default.nix         | 40 ------------
 .../universal-remote-card/package.nix         | 40 ++++++++++++
 .../vacuum-card/default.nix                   | 38 ------------
 .../vacuum-card/package.nix                   | 38 ++++++++++++
 .../valetudo-map-card/default.nix             | 40 ------------
 .../valetudo-map-card/package.nix             | 40 ++++++++++++
 .../weather-card/default.nix                  | 34 ----------
 .../weather-card/package.nix                  | 34 ++++++++++
 .../zigbee2mqtt-networkmap/default.nix        | 62 -------------------
 .../zigbee2mqtt-networkmap/package.nix        | 62 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 44 files changed, 869 insertions(+), 919 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/button-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
 delete mode 100755 pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/default.nix
 create mode 100755 pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/package.nix
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/default.nix
 create mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix
deleted file mode 100644
index 739491acb180..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "apexcharts-card";
-  version = "2.1.2";
-
-  src = fetchFromGitHub {
-    owner = "RomRider";
-    repo = "apexcharts-card";
-    rev = "v${version}";
-    hash = "sha256-bB/FCNVBK8vOfT3q9+qNssNJCtiN7ReqrsJoobf5dpU=";
-  };
-
-  npmDepsHash = "sha256-vT5/9/cHkUidqxQdoJK4U7mzuk8w/ryEaqKPxy5MNcY=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -R dist/* $out/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "A Lovelace card to display advanced graphs and charts based on ApexChartsJS for Home Assistant";
-    homepage = "https://github.com/RomRider/apexcharts-card";
-    changelog = "https://github.com/RomRider/apexcharts-card/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
new file mode 100644
index 000000000000..739491acb180
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/apexcharts-card/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "apexcharts-card";
+  version = "2.1.2";
+
+  src = fetchFromGitHub {
+    owner = "RomRider";
+    repo = "apexcharts-card";
+    rev = "v${version}";
+    hash = "sha256-bB/FCNVBK8vOfT3q9+qNssNJCtiN7ReqrsJoobf5dpU=";
+  };
+
+  npmDepsHash = "sha256-vT5/9/cHkUidqxQdoJK4U7mzuk8w/ryEaqKPxy5MNcY=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -R dist/* $out/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "A Lovelace card to display advanced graphs and charts based on ApexChartsJS for Home Assistant";
+    homepage = "https://github.com/RomRider/apexcharts-card";
+    changelog = "https://github.com/RomRider/apexcharts-card/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix
deleted file mode 100644
index a9e8e5485c1c..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  mkYarnPackage,
-  fetchYarnDeps,
-  fetchFromGitHub,
-}:
-
-mkYarnPackage rec {
-  pname = "atomic-calendar-revive";
-  version = "10.0.0";
-
-  src = fetchFromGitHub {
-    owner = "totaldebug";
-    repo = "atomic-calendar-revive";
-    rev = "v${version}";
-    hash = "sha256-TaxvxAUcewQH0IMJ0/VjW4+T6squ1tuZIFGn3PE3jhU=";
-  };
-
-  packageJSON = ./package.json;
-
-  offlineCache = fetchYarnDeps {
-    name = "${pname}-yarn-offline-cache";
-    yarnLock = src + "/yarn.lock";
-    hash = "sha256-d3lk3mwgaWMPFl/EDUWH/tUlAC7OfhNycOLbi1GzkfM=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn run build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp ./deps/atomic-calendar-revive/dist/atomic-calendar-revive.js $out
-
-    runHook postInstall
-  '';
-
-  doDist = false;
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    changelog = "https://github.com/totaldebug/atomic-calendar-revive/releases/tag/v${src.rev}";
-    description = "An advanced calendar card for Home Assistant Lovelace";
-    homepage = "https://github.com/totaldebug/atomic-calendar-revive";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix
new file mode 100644
index 000000000000..a9e8e5485c1c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/atomic-calendar-revive/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchYarnDeps,
+  fetchFromGitHub,
+}:
+
+mkYarnPackage rec {
+  pname = "atomic-calendar-revive";
+  version = "10.0.0";
+
+  src = fetchFromGitHub {
+    owner = "totaldebug";
+    repo = "atomic-calendar-revive";
+    rev = "v${version}";
+    hash = "sha256-TaxvxAUcewQH0IMJ0/VjW4+T6squ1tuZIFGn3PE3jhU=";
+  };
+
+  packageJSON = ./package.json;
+
+  offlineCache = fetchYarnDeps {
+    name = "${pname}-yarn-offline-cache";
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-d3lk3mwgaWMPFl/EDUWH/tUlAC7OfhNycOLbi1GzkfM=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp ./deps/atomic-calendar-revive/dist/atomic-calendar-revive.js $out
+
+    runHook postInstall
+  '';
+
+  doDist = false;
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    changelog = "https://github.com/totaldebug/atomic-calendar-revive/releases/tag/v${src.rev}";
+    description = "An advanced calendar card for Home Assistant Lovelace";
+    homepage = "https://github.com/totaldebug/atomic-calendar-revive";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/default.nix
deleted file mode 100644
index 365ebb92395d..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bubble-card";
-  version = "2.3.0";
-
-  dontBuild = true;
-
-  src = fetchFromGitHub {
-    owner = "Clooos";
-    repo = "Bubble-Card";
-    rev = "v${version}";
-    hash = "sha256-CzjbTNacrfgzeV/rHoJZntjE3EdfZK/GUPg4uPfTNFg=";
-  };
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    install -m0644 dist/bubble-card.js $out
-    install -m0644 dist/bubble-pop-up-fix.js $out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/Clooos/bubble-card/releases/tag/v${version}";
-    description = "Bubble Card is a minimalist card collection for Home Assistant with a nice pop-up touch.";
-    homepage = "https://github.com/Clooos/Bubble-Card";
-    license = licenses.mit;
-    maintainers = with maintainers; [ pta2002 ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
new file mode 100644
index 000000000000..365ebb92395d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/bubble-card/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bubble-card";
+  version = "2.3.0";
+
+  dontBuild = true;
+
+  src = fetchFromGitHub {
+    owner = "Clooos";
+    repo = "Bubble-Card";
+    rev = "v${version}";
+    hash = "sha256-CzjbTNacrfgzeV/rHoJZntjE3EdfZK/GUPg4uPfTNFg=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    install -m0644 dist/bubble-card.js $out
+    install -m0644 dist/bubble-pop-up-fix.js $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/Clooos/bubble-card/releases/tag/v${version}";
+    description = "Bubble Card is a minimalist card collection for Home Assistant with a nice pop-up touch.";
+    homepage = "https://github.com/Clooos/Bubble-Card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ pta2002 ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/default.nix
deleted file mode 100644
index e0c4883406cc..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  mkYarnPackage,
-  fetchYarnDeps,
-  fetchFromGitHub,
-}:
-
-mkYarnPackage rec {
-  pname = "button-card";
-  version = "4.1.2";
-
-  src = fetchFromGitHub {
-    owner = "custom-cards";
-    repo = "button-card";
-    rev = "v${version}";
-    hash = "sha256-Ntg1sNgAehcL2fT0rP0YHzV5q6rB5p1TyFXtbZyB3Vo=";
-  };
-
-  packageJSON = ./package.json;
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = src + "/yarn.lock";
-    hash = "sha256-OFnsRR9zA9D22xBdh4XfLueGVA2ERXmGEp54x0OFDFY=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp ./deps/button-card/dist/button-card.js $out
-
-    runHook postInstall
-  '';
-
-  doDist = false;
-
-  meta = with lib; {
-    description = "Lovelace button-card for home assistant";
-    homepage = "https://github.com/custom-cards/button-card";
-    changelog = "https://github.com/custom-cards/button-card/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
new file mode 100644
index 000000000000..e0c4883406cc
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/button-card/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchYarnDeps,
+  fetchFromGitHub,
+}:
+
+mkYarnPackage rec {
+  pname = "button-card";
+  version = "4.1.2";
+
+  src = fetchFromGitHub {
+    owner = "custom-cards";
+    repo = "button-card";
+    rev = "v${version}";
+    hash = "sha256-Ntg1sNgAehcL2fT0rP0YHzV5q6rB5p1TyFXtbZyB3Vo=";
+  };
+
+  packageJSON = ./package.json;
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = src + "/yarn.lock";
+    hash = "sha256-OFnsRR9zA9D22xBdh4XfLueGVA2ERXmGEp54x0OFDFY=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp ./deps/button-card/dist/button-card.js $out
+
+    runHook postInstall
+  '';
+
+  doDist = false;
+
+  meta = with lib; {
+    description = "Lovelace button-card for home assistant";
+    homepage = "https://github.com/custom-cards/button-card";
+    changelog = "https://github.com/custom-cards/button-card/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ k900 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/default.nix
deleted file mode 100644
index 28f3c6f6e94c..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "lovelace-card-mod";
-  version = "3.4.3";
-
-  src = fetchFromGitHub {
-    owner = "thomasloven";
-    repo = "lovelace-card-mod";
-    rev = "v${version}";
-    hash = "sha256-LFKOTu0SBeHpf8Hjvsgc/xOUux9d4lBCshdD9u7eO5o=";
-  };
-
-  npmDepsHash = "sha256-JJexFmVbDHi2JCiCpcDupzVf0xfwy+vqWILq/dLVcBo=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp card-mod.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "card-mod.js";
-
-  meta = with lib; {
-    description = "Add CSS styles to (almost) any lovelace card";
-    homepage = "https://github.com/thomasloven/lovelace-card-mod";
-    license = licenses.mit;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix
new file mode 100644
index 000000000000..28f3c6f6e94c
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "lovelace-card-mod";
+  version = "3.4.3";
+
+  src = fetchFromGitHub {
+    owner = "thomasloven";
+    repo = "lovelace-card-mod";
+    rev = "v${version}";
+    hash = "sha256-LFKOTu0SBeHpf8Hjvsgc/xOUux9d4lBCshdD9u7eO5o=";
+  };
+
+  npmDepsHash = "sha256-JJexFmVbDHi2JCiCpcDupzVf0xfwy+vqWILq/dLVcBo=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp card-mod.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "card-mod.js";
+
+  meta = with lib; {
+    description = "Add CSS styles to (almost) any lovelace card";
+    homepage = "https://github.com/thomasloven/lovelace-card-mod";
+    license = licenses.mit;
+    maintainers = with maintainers; [ k900 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/default.nix
deleted file mode 100644
index bed75c9c63b7..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "decluttering-card";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "custom-cards";
-    repo = "decluttering-card";
-    rev = "v${version}";
-    hash = "sha256-8pf7G6RbLdpIdXYz801+wwAc3NcNs8l0x4fSGqlAmG0=";
-  };
-
-  npmDepsHash = "sha256-9tmEfKo8n2LR+r40hEqOfn7w6/P29XQ+KZSHL97wUuY=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/decluttering-card.js $out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Declutter your lovelace configuration with the help of this card";
-    homepage = "https://github.com/custom-cards/decluttering-card";
-    changelog = "https://github.com/custom-cards/decluttering-card/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/package.nix
new file mode 100644
index 000000000000..bed75c9c63b7
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/decluttering-card/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "decluttering-card";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "custom-cards";
+    repo = "decluttering-card";
+    rev = "v${version}";
+    hash = "sha256-8pf7G6RbLdpIdXYz801+wwAc3NcNs8l0x4fSGqlAmG0=";
+  };
+
+  npmDepsHash = "sha256-9tmEfKo8n2LR+r40hEqOfn7w6/P29XQ+KZSHL97wUuY=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/decluttering-card.js $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Declutter your lovelace configuration with the help of this card";
+    homepage = "https://github.com/custom-cards/decluttering-card";
+    changelog = "https://github.com/custom-cards/decluttering-card/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ k900 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
deleted file mode 100644
index 8a51d530a0bf..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  pkgs,
-  callPackage,
-}:
-
-{
-  apexcharts-card = callPackage ./apexcharts-card { };
-
-  atomic-calendar-revive = callPackage ./atomic-calendar-revive { };
-
-  bubble-card = callPackage ./bubble-card { };
-
-  button-card = callPackage ./button-card { };
-
-  card-mod = callPackage ./card-mod { };
-
-  decluttering-card = callPackage ./decluttering-card { };
-
-  hourly-weather = callPackage ./hourly-weather { };
-
-  lg-webos-remote-control = callPackage ./lg-webos-remote-control { };
-
-  light-entity-card = callPackage ./light-entity-card { };
-
-  mini-graph-card = callPackage ./mini-graph-card { };
-
-  mini-media-player = callPackage ./mini-media-player { };
-
-  multiple-entity-row = callPackage ./multiple-entity-row { };
-
-  mushroom = callPackage ./mushroom { };
-
-  rmv-card = callPackage ./rmv-card { };
-
-  sankey-chart = callPackage ./sankey-chart { };
-
-  template-entity-row = callPackage ./template-entity-row { };
-
-  universal-remote-card = callPackage ./universal-remote-card { };
-
-  vacuum-card = callPackage ./vacuum-card { };
-
-  valetudo-map-card = callPackage ./valetudo-map-card { };
-
-  weather-card = callPackage ./weather-card { };
-
-  zigbee2mqtt-networkmap = callPackage ./zigbee2mqtt-networkmap { };
-}
-// lib.optionalAttrs pkgs.config.allowAliases {
-  android-tv-card = lib.warnOnInstantiate "`home-assistant-custom-lovelace-modules.android-tv-card` has been renamed to `universal-remote-card`" pkgs.home-assistant-custom-lovelace-modules.universal-remote-card;
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/default.nix
deleted file mode 100644
index 0595fa25ed88..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "hourly-weather";
-  version = "6.4.0";
-
-  src = fetchFromGitHub {
-    owner = "decompil3d";
-    repo = "lovelace-hourly-weather";
-    rev = version;
-    hash = "sha256-Aaeo3dL7N2vRTQU6bEj+jfxUAclI+8ROAUuF0PeOdw8=";
-  };
-
-  npmDepsHash = "sha256-unTZvllmfEBXWgEbObJWMPpEJzgrihKKK1eMREWpbVE=";
-
-  env.CYPRESS_INSTALL_BINARY = "0";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/hourly-weather.js $out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Hourly weather card for Home Assistant. Visualize upcoming weather conditions as a colored horizontal bar";
-    homepage = "https://github.com/decompil3d/lovelace-hourly-weather";
-    license = licenses.mit;
-    maintainers = with maintainers; [ matthiasbeyer ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix
new file mode 100644
index 000000000000..0595fa25ed88
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/hourly-weather/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "hourly-weather";
+  version = "6.4.0";
+
+  src = fetchFromGitHub {
+    owner = "decompil3d";
+    repo = "lovelace-hourly-weather";
+    rev = version;
+    hash = "sha256-Aaeo3dL7N2vRTQU6bEj+jfxUAclI+8ROAUuF0PeOdw8=";
+  };
+
+  npmDepsHash = "sha256-unTZvllmfEBXWgEbObJWMPpEJzgrihKKK1eMREWpbVE=";
+
+  env.CYPRESS_INSTALL_BINARY = "0";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/hourly-weather.js $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Hourly weather card for Home Assistant. Visualize upcoming weather conditions as a colored horizontal bar";
+    homepage = "https://github.com/decompil3d/lovelace-hourly-weather";
+    license = licenses.mit;
+    maintainers = with maintainers; [ matthiasbeyer ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/default.nix
deleted file mode 100644
index 674dd3b4e741..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "lg-webos-remote-control";
-  version = "2.0.3";
-
-  src = fetchFromGitHub {
-    owner = "madmicio";
-    repo = "LG-WebOS-Remote-Control";
-    rev = version;
-    hash = "sha256-ICOAi8q8dWrBFCv18JYSWc6MIwqxfDXOcc6kCKLGehs=";
-  };
-
-  npmDepsHash = "sha256-kN+i0ic1JWs6kqnAliiO4yVMDXwfZaQsRGKeV9A0MxE=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/lg-remote-control.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "lg-remote-control.js";
-
-  meta = with lib; {
-    description = "Remote Control for LG TV WebOS";
-    homepage = "https://github.com/madmicio/LG-WebOS-Remote-Control";
-    license = licenses.mit;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
new file mode 100644
index 000000000000..674dd3b4e741
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/lg-webos-remote-control/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "lg-webos-remote-control";
+  version = "2.0.3";
+
+  src = fetchFromGitHub {
+    owner = "madmicio";
+    repo = "LG-WebOS-Remote-Control";
+    rev = version;
+    hash = "sha256-ICOAi8q8dWrBFCv18JYSWc6MIwqxfDXOcc6kCKLGehs=";
+  };
+
+  npmDepsHash = "sha256-kN+i0ic1JWs6kqnAliiO4yVMDXwfZaQsRGKeV9A0MxE=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/lg-remote-control.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "lg-remote-control.js";
+
+  meta = with lib; {
+    description = "Remote Control for LG TV WebOS";
+    homepage = "https://github.com/madmicio/LG-WebOS-Remote-Control";
+    license = licenses.mit;
+    maintainers = with maintainers; [ k900 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix
deleted file mode 100644
index 82a46f40e5ba..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "light-entity-card";
-  version = "6.1.3";
-
-  src = fetchFromGitHub {
-    owner = "ljmerza";
-    repo = "light-entity-card";
-    rev = "refs/tags/${version}";
-    hash = "sha256-DtpNKcnxMWbKwfIwo9R2g2Vux9oAjTI0URixGC41qeA=";
-  };
-
-  npmDepsHash = "sha256-EZDTWtn3joikwiC5Kfn94+tXRDpBhMDHqHozfIkfbJ0=";
-
-  env.NODE_OPTIONS = "--openssl-legacy-provider";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -v dist/light-entity-card.js* $out/
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "light-entity-card.js";
-
-  meta = with lib; {
-    description = "Control any light or switch entity";
-    homepage = "https://github.com/ljmerza/light-entity-card";
-    changelog = "https://github.com/ljmerza/light-entity-card/releases/tag/${version}";
-    maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
new file mode 100644
index 000000000000..82a46f40e5ba
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/light-entity-card/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "light-entity-card";
+  version = "6.1.3";
+
+  src = fetchFromGitHub {
+    owner = "ljmerza";
+    repo = "light-entity-card";
+    rev = "refs/tags/${version}";
+    hash = "sha256-DtpNKcnxMWbKwfIwo9R2g2Vux9oAjTI0URixGC41qeA=";
+  };
+
+  npmDepsHash = "sha256-EZDTWtn3joikwiC5Kfn94+tXRDpBhMDHqHozfIkfbJ0=";
+
+  env.NODE_OPTIONS = "--openssl-legacy-provider";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -v dist/light-entity-card.js* $out/
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "light-entity-card.js";
+
+  meta = with lib; {
+    description = "Control any light or switch entity";
+    homepage = "https://github.com/ljmerza/light-entity-card";
+    changelog = "https://github.com/ljmerza/light-entity-card/releases/tag/${version}";
+    maintainers = with maintainers; [ SuperSandro2000 ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/default.nix
deleted file mode 100644
index 8acd2f29809d..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "mini-graph-card";
-  version = "0.12.1";
-
-  src = fetchFromGitHub {
-    owner = "kalkih";
-    repo = "mini-graph-card";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-cDgfAfS4U3ihN808KPcG+jEQR+S2Q1M5SPqOkkYwYkI=";
-  };
-
-  npmDepsHash = "sha256-v+DqUAMNtDruR8E0sy7uAu3jndZUHkOw2xKtpY163R8=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -v dist/mini-graph-card-bundle.js $out/
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "mini-graph-card-bundle.js";
-
-  meta = with lib; {
-    changelog = "https://github.com/kalkih/mini-graph-card/releases/tag/v${version}";
-    description = "Minimalistic graph card for Home Assistant Lovelace UI";
-    homepage = "https://github.com/kalkih/mini-graph-card";
-    maintainers = with maintainers; [ hexa ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
new file mode 100644
index 000000000000..8acd2f29809d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-graph-card/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "mini-graph-card";
+  version = "0.12.1";
+
+  src = fetchFromGitHub {
+    owner = "kalkih";
+    repo = "mini-graph-card";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-cDgfAfS4U3ihN808KPcG+jEQR+S2Q1M5SPqOkkYwYkI=";
+  };
+
+  npmDepsHash = "sha256-v+DqUAMNtDruR8E0sy7uAu3jndZUHkOw2xKtpY163R8=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -v dist/mini-graph-card-bundle.js $out/
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "mini-graph-card-bundle.js";
+
+  meta = with lib; {
+    changelog = "https://github.com/kalkih/mini-graph-card/releases/tag/v${version}";
+    description = "Minimalistic graph card for Home Assistant Lovelace UI";
+    homepage = "https://github.com/kalkih/mini-graph-card";
+    maintainers = with maintainers; [ hexa ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/default.nix
deleted file mode 100644
index ebfca7e42437..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "mini-media-player";
-  version = "1.16.9";
-
-  src = fetchFromGitHub {
-    owner = "kalkih";
-    repo = "mini-media-player";
-    rev = "v${version}";
-    hash = "sha256-tEG8xmqsPDssXmsCobHJoNK3qdRvBRe6FcTfm16r6+g=";
-  };
-
-  npmDepsHash = "sha256-pN6Hq0ECnmSZgKPoSfdAQsqNykUakLqRCTyLGVK57KQ=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -v ./dist/mini-media-player-bundle.js $out/
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "mini-media-player-bundle.js";
-
-  meta = with lib; {
-    changelog = "https://github.com/kalkih/mini-media-player/releases/tag/v${version}";
-    description = "Minimalistic media card for Home Assistant Lovelace UI";
-    homepage = "https://github.com/kalkih/mini-media-player";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
new file mode 100644
index 000000000000..ebfca7e42437
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mini-media-player/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "mini-media-player";
+  version = "1.16.9";
+
+  src = fetchFromGitHub {
+    owner = "kalkih";
+    repo = "mini-media-player";
+    rev = "v${version}";
+    hash = "sha256-tEG8xmqsPDssXmsCobHJoNK3qdRvBRe6FcTfm16r6+g=";
+  };
+
+  npmDepsHash = "sha256-pN6Hq0ECnmSZgKPoSfdAQsqNykUakLqRCTyLGVK57KQ=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -v ./dist/mini-media-player-bundle.js $out/
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "mini-media-player-bundle.js";
+
+  meta = with lib; {
+    changelog = "https://github.com/kalkih/mini-media-player/releases/tag/v${version}";
+    description = "Minimalistic media card for Home Assistant Lovelace UI";
+    homepage = "https://github.com/kalkih/mini-media-player";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/default.nix
deleted file mode 100644
index 2ece70bd477d..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  mkYarnPackage,
-  fetchFromGitHub,
-  fetchYarnDeps,
-}:
-
-mkYarnPackage rec {
-  pname = "multiple-entity-row";
-  version = "4.5.1";
-
-  src = fetchFromGitHub {
-    owner = "benct";
-    repo = "lovelace-multiple-entity-row";
-    rev = "v${version}";
-    hash = "sha256-CXRgXyH1NUg7ssQhenqP0tXr1m2qOkHna3Rf30K3SjI=";
-  };
-
-  packageJSON = ./package.json;
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
-    hash = "sha256-8YIcQhbYf0e2xO620zVHEk/0sssBmzF/jCq+2za+D6E=";
-  };
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    install -m0644 ./deps/multiple-entity-row/multiple-entity-row.js $out
-
-    runHook postInstall
-  '';
-
-  doDist = false;
-
-  meta = with lib; {
-    description = "Show multiple entity states and attributes on entity rows in Home Assistant's Lovelace UI";
-    homepage = "https://github.com/benct/lovelace-multiple-entity-row";
-    changelog = "https://github.com/benct/lovelace-multiple-entity-row/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
new file mode 100644
index 000000000000..2ece70bd477d
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/multiple-entity-row/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  mkYarnPackage,
+  fetchFromGitHub,
+  fetchYarnDeps,
+}:
+
+mkYarnPackage rec {
+  pname = "multiple-entity-row";
+  version = "4.5.1";
+
+  src = fetchFromGitHub {
+    owner = "benct";
+    repo = "lovelace-multiple-entity-row";
+    rev = "v${version}";
+    hash = "sha256-CXRgXyH1NUg7ssQhenqP0tXr1m2qOkHna3Rf30K3SjI=";
+  };
+
+  packageJSON = ./package.json;
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-8YIcQhbYf0e2xO620zVHEk/0sssBmzF/jCq+2za+D6E=";
+  };
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    install -m0644 ./deps/multiple-entity-row/multiple-entity-row.js $out
+
+    runHook postInstall
+  '';
+
+  doDist = false;
+
+  meta = with lib; {
+    description = "Show multiple entity states and attributes on entity rows in Home Assistant's Lovelace UI";
+    homepage = "https://github.com/benct/lovelace-multiple-entity-row";
+    changelog = "https://github.com/benct/lovelace-multiple-entity-row/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/default.nix
deleted file mode 100644
index 61b4ff21e4ec..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "mushroom";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "piitaya";
-    repo = "lovelace-mushroom";
-    rev = "v${version}";
-    hash = "sha256-EMKGf/oULS1aqaNWvw2aDxiY8jq3WihwLy1uVW4KeBU=";
-  };
-
-  npmDepsHash = "sha256-QL0JxHsf6QcP/s+5ZCFei7kv/avhoUWoz/7tqkvW0aQ=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    install -m0644 dist/mushroom.js $out
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/piitaya/lovelace-mushroom/releases/tag/v${version}";
-    description = "Mushroom Cards - Build a beautiful dashboard easily";
-    homepage = "https://github.com/piitaya/lovelace-mushroom";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
new file mode 100644
index 000000000000..61b4ff21e4ec
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/mushroom/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "mushroom";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "piitaya";
+    repo = "lovelace-mushroom";
+    rev = "v${version}";
+    hash = "sha256-EMKGf/oULS1aqaNWvw2aDxiY8jq3WihwLy1uVW4KeBU=";
+  };
+
+  npmDepsHash = "sha256-QL0JxHsf6QcP/s+5ZCFei7kv/avhoUWoz/7tqkvW0aQ=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    install -m0644 dist/mushroom.js $out
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/piitaya/lovelace-mushroom/releases/tag/v${version}";
+    description = "Mushroom Cards - Build a beautiful dashboard easily";
+    homepage = "https://github.com/piitaya/lovelace-mushroom";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/default.nix
deleted file mode 100644
index ec1fc6b201e0..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-stdenv.mkDerivation {
-  pname = "rmv-card";
-  version = "0-unstable-2023-10-09";
-
-  src = fetchFromGitHub {
-    owner = "custom-cards";
-    repo = "rmv-card";
-    rev = "b0b2af1565bb69b8d304285cae163cb15883c9ab";
-    hash = "sha256-9chkS4wqkeNqeYGWdG00bwJOdDbsI+9VwWWfH+5TJoY=";
-  };
-
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp rmv-card.js $out/
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = with lib; {
-    description = "Custom card for the RMV component";
-    homepage = "https://github.com/custom-cards/rmv-card";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ hexa ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix
new file mode 100644
index 000000000000..ec1fc6b201e0
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/rmv-card/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+stdenv.mkDerivation {
+  pname = "rmv-card";
+  version = "0-unstable-2023-10-09";
+
+  src = fetchFromGitHub {
+    owner = "custom-cards";
+    repo = "rmv-card";
+    rev = "b0b2af1565bb69b8d304285cae163cb15883c9ab";
+    hash = "sha256-9chkS4wqkeNqeYGWdG00bwJOdDbsI+9VwWWfH+5TJoY=";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp rmv-card.js $out/
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = with lib; {
+    description = "Custom card for the RMV component";
+    homepage = "https://github.com/custom-cards/rmv-card";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix
deleted file mode 100644
index 308d5bba3170..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "sankey-chart";
-  version = "3.6.0";
-
-  src = fetchFromGitHub {
-    owner = "MindFreeze";
-    repo = "ha-sankey-chart";
-    rev = "v${version}";
-    hash = "sha256-Yjh9HrL7zcMFSlXLRW071zG4Wiyv9q2siIw5Ego4e80=";
-  };
-
-  npmDepsHash = "sha256-rrzBw+zkvSf6+ABSGfC8rvtQ+pxYyZOPDW7TBpA0ysQ=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out/
-    cp -v dist/ha-sankey-chart.js $out/sankey-chart.js
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Home Assistant lovelace card to display a sankey chart.";
-    homepage = "https://github.com/MindFreeze/ha-sankey-chart";
-    changelog = "https://github.com/MindFreeze/ha-sankey-chart/blob/${src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hexa ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix
new file mode 100644
index 000000000000..308d5bba3170
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/sankey-chart/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "sankey-chart";
+  version = "3.6.0";
+
+  src = fetchFromGitHub {
+    owner = "MindFreeze";
+    repo = "ha-sankey-chart";
+    rev = "v${version}";
+    hash = "sha256-Yjh9HrL7zcMFSlXLRW071zG4Wiyv9q2siIw5Ego4e80=";
+  };
+
+  npmDepsHash = "sha256-rrzBw+zkvSf6+ABSGfC8rvtQ+pxYyZOPDW7TBpA0ysQ=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out/
+    cp -v dist/ha-sankey-chart.js $out/sankey-chart.js
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Home Assistant lovelace card to display a sankey chart.";
+    homepage = "https://github.com/MindFreeze/ha-sankey-chart";
+    changelog = "https://github.com/MindFreeze/ha-sankey-chart/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ hexa ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/default.nix
deleted file mode 100644
index d4fbd31640ec..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "template-entity-row";
-  version = "1.4.1";
-
-  src = fetchFromGitHub {
-    owner = "thomasloven";
-    repo = "lovelace-template-entity-row";
-    rev = "v${version}";
-    hash = "sha256-XQxdnRQywWki5mJhmQU5Etz2XSB8jYC32tFGLWb3IXs=";
-  };
-
-  npmDepsHash = "sha256-fJ+2LWXtUH4PiHhoVhMMxdCnCjfH+xzk+vjI44rKF60=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp template-entity-row.js $out/
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    changelog = "https://github.com/thomasloven/lovelace-template-entity-row/releases/tag/${src.rev}";
-    description = "Display whatever you want in an entities card row";
-    homepage = "https://github.com/thomasloven/lovelace-template-entity-row";
-    license = licenses.mit;
-    maintainers = with maintainers; [ hexa ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/package.nix
new file mode 100644
index 000000000000..d4fbd31640ec
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/template-entity-row/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "template-entity-row";
+  version = "1.4.1";
+
+  src = fetchFromGitHub {
+    owner = "thomasloven";
+    repo = "lovelace-template-entity-row";
+    rev = "v${version}";
+    hash = "sha256-XQxdnRQywWki5mJhmQU5Etz2XSB8jYC32tFGLWb3IXs=";
+  };
+
+  npmDepsHash = "sha256-fJ+2LWXtUH4PiHhoVhMMxdCnCjfH+xzk+vjI44rKF60=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp template-entity-row.js $out/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    changelog = "https://github.com/thomasloven/lovelace-template-entity-row/releases/tag/${src.rev}";
+    description = "Display whatever you want in an entities card row";
+    homepage = "https://github.com/thomasloven/lovelace-template-entity-row";
+    license = licenses.mit;
+    maintainers = with maintainers; [ hexa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix
deleted file mode 100644
index 7ebb02264ee0..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "universal-remote-card";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "Nerwyn";
-    repo = "android-tv-card";
-    rev = version;
-    hash = "sha256-Gw8lPAXKZ/PqeH7DeKMU/ZIM+s9xwzDGWzR/G82fOfI=";
-  };
-
-  patches = [ ./dont-call-git.patch ];
-
-  npmDepsHash = "sha256-QN7X44yRZDoS/KAQU+FxkExwvED47E/5rvKNqUjYwKA=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/universal-remote-card.min.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "universal-remote-card.min.js";
-
-  meta = with lib; {
-    description = "Completely customizable universal remote card for Home Assistant. Supports multiple platforms out of the box";
-    homepage = "https://github.com/Nerwyn/android-tv-card";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
new file mode 100644
index 000000000000..7ebb02264ee0
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/universal-remote-card/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "universal-remote-card";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "Nerwyn";
+    repo = "android-tv-card";
+    rev = version;
+    hash = "sha256-Gw8lPAXKZ/PqeH7DeKMU/ZIM+s9xwzDGWzR/G82fOfI=";
+  };
+
+  patches = [ ./dont-call-git.patch ];
+
+  npmDepsHash = "sha256-QN7X44yRZDoS/KAQU+FxkExwvED47E/5rvKNqUjYwKA=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/universal-remote-card.min.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "universal-remote-card.min.js";
+
+  meta = with lib; {
+    description = "Completely customizable universal remote card for Home Assistant. Supports multiple platforms out of the box";
+    homepage = "https://github.com/Nerwyn/android-tv-card";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ k900 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/default.nix
deleted file mode 100755
index 7caf03b226a0..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "vacuum-card";
-  version = "2.10.1";
-
-  src = fetchFromGitHub {
-    owner = "denysdovhan";
-    repo = "vacuum-card";
-    rev = "v${version}";
-    hash = "sha256-NJeD6YhXmNNBuhRWjK74sTrxzXyGSbehm5lz05sNA3Y=";
-  };
-
-  npmDepsHash = "sha256-x+pq58chBSgFVGr9Xtka5/MH/AHV0zMpyKfA/kEEXBM=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/vacuum-card.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "vacuum-card.js";
-
-  meta = with lib; {
-    description = "Vacuum cleaner card for Home Assistant Lovelace UI";
-    homepage = "https://github.com/denysdovhan/vacuum-card";
-    license = licenses.mit;
-    maintainers = with maintainers; [ baksa ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix
new file mode 100755
index 000000000000..7caf03b226a0
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/vacuum-card/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "vacuum-card";
+  version = "2.10.1";
+
+  src = fetchFromGitHub {
+    owner = "denysdovhan";
+    repo = "vacuum-card";
+    rev = "v${version}";
+    hash = "sha256-NJeD6YhXmNNBuhRWjK74sTrxzXyGSbehm5lz05sNA3Y=";
+  };
+
+  npmDepsHash = "sha256-x+pq58chBSgFVGr9Xtka5/MH/AHV0zMpyKfA/kEEXBM=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/vacuum-card.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "vacuum-card.js";
+
+  meta = with lib; {
+    description = "Vacuum cleaner card for Home Assistant Lovelace UI";
+    homepage = "https://github.com/denysdovhan/vacuum-card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ baksa ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/default.nix
deleted file mode 100644
index d08b8dd0ba60..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "lovelace-valetudo-map-card";
-  version = "2023.04.0";
-
-  src = fetchFromGitHub {
-    owner = "Hypfer";
-    repo = "lovelace-valetudo-map-card";
-    rev = "v${version}";
-    hash = "sha256-owOIbA1tRlnbWJ/p/wAUpeDnz/Wzu+GmUammJ6VFxHc=";
-  };
-
-  patches = [ ./remove-git-dependency.patch ];
-
-  npmDepsHash = "sha256-xHHbOt9HW+zJAhHEDy2V5eYyLv4e3OrUbnzqeJasSng=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/valetudo-map-card.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "valetudo-map-card.js";
-
-  meta = with lib; {
-    description = "Display the map from a valetudo-enabled robot in a home assistant dashboard card";
-    homepage = "https://github.com/Hypfer/lovelace-valetudo-map-card";
-    license = licenses.mit;
-    maintainers = with maintainers; [ k900 ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix
new file mode 100644
index 000000000000..d08b8dd0ba60
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/valetudo-map-card/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+}:
+
+buildNpmPackage rec {
+  pname = "lovelace-valetudo-map-card";
+  version = "2023.04.0";
+
+  src = fetchFromGitHub {
+    owner = "Hypfer";
+    repo = "lovelace-valetudo-map-card";
+    rev = "v${version}";
+    hash = "sha256-owOIbA1tRlnbWJ/p/wAUpeDnz/Wzu+GmUammJ6VFxHc=";
+  };
+
+  patches = [ ./remove-git-dependency.patch ];
+
+  npmDepsHash = "sha256-xHHbOt9HW+zJAhHEDy2V5eYyLv4e3OrUbnzqeJasSng=";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/valetudo-map-card.js $out
+
+    runHook postInstall
+  '';
+
+  passthru.entrypoint = "valetudo-map-card.js";
+
+  meta = with lib; {
+    description = "Display the map from a valetudo-enabled robot in a home assistant dashboard card";
+    homepage = "https://github.com/Hypfer/lovelace-valetudo-map-card";
+    license = licenses.mit;
+    maintainers = with maintainers; [ k900 ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix
deleted file mode 100644
index 63bc63e29a93..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "weather-card";
-  version = "1.5.0";
-
-  src = fetchFromGitHub {
-    owner = "bramkragten";
-    repo = "weather-card";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-pod5cayaHP+4vgdBgBRMQ7szkyz9HLaKVJWQX36XdTY=";
-  };
-  dontBuild = true;
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp dist/weather-card.js $out/
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Weather Card with animated icons for Home Assistant Lovelace";
-    homepage = "https://github.com/bramkragten/weather-card";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ matthiasbeyer ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/package.nix
new file mode 100644
index 000000000000..63bc63e29a93
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-card/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "weather-card";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "bramkragten";
+    repo = "weather-card";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pod5cayaHP+4vgdBgBRMQ7szkyz9HLaKVJWQX36XdTY=";
+  };
+  dontBuild = true;
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp dist/weather-card.js $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Weather Card with animated icons for Home Assistant Lovelace";
+    homepage = "https://github.com/bramkragten/weather-card";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ matthiasbeyer ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/default.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/default.nix
deleted file mode 100644
index 8de17253e000..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchYarnDeps,
-  mkYarnPackage,
-}:
-
-mkYarnPackage rec {
-  pname = "zigbee2mqtt-networkmap";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "azuwis";
-    repo = "zigbee2mqtt-networkmap";
-    rev = "v${version}";
-    hash = "sha256-K4DyrurC4AzzJCcB4CS9UlQbUQSWpR7PevA2JFFMRZM=";
-  };
-
-  packageJSON = ./package.json;
-
-  offlineCache = fetchYarnDeps {
-    yarnLock = "${src}/yarn.lock";
-    hash = "sha256-h/5TWaIg8AfY6I/JBRmUF6yCCbxCMs9nRECWEaaK2to=";
-  };
-
-  configurePhase = ''
-    cp -r $node_modules node_modules
-    chmod +w node_modules
-  '';
-
-  buildPhase = ''
-    runHook preBuild
-
-    yarn --offline build
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -v dist/zigbee2mqtt-networkmap.js $out/
-
-    runHook postInstall
-  '';
-
-  dontFixup = true;
-
-  doDist = false;
-
-  passthru.entrypoint = "zigbee2mqtt-networkmap.js";
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    changelog = "https://github.com/azuwis/zigbee2mqtt-networkmap/releases/tag/v${version}";
-    description = "Home Assistant Custom Card to show Zigbee2mqtt network map";
-    homepage = "https://github.com/azuwis/zigbee2mqtt-networkmap";
-    maintainers = with maintainers; [ azuwis ];
-    license = licenses.mit;
-  };
-}
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
new file mode 100644
index 000000000000..8de17253e000
--- /dev/null
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/zigbee2mqtt-networkmap/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchYarnDeps,
+  mkYarnPackage,
+}:
+
+mkYarnPackage rec {
+  pname = "zigbee2mqtt-networkmap";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "azuwis";
+    repo = "zigbee2mqtt-networkmap";
+    rev = "v${version}";
+    hash = "sha256-K4DyrurC4AzzJCcB4CS9UlQbUQSWpR7PevA2JFFMRZM=";
+  };
+
+  packageJSON = ./package.json;
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${src}/yarn.lock";
+    hash = "sha256-h/5TWaIg8AfY6I/JBRmUF6yCCbxCMs9nRECWEaaK2to=";
+  };
+
+  configurePhase = ''
+    cp -r $node_modules node_modules
+    chmod +w node_modules
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+
+    yarn --offline build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -v dist/zigbee2mqtt-networkmap.js $out/
+
+    runHook postInstall
+  '';
+
+  dontFixup = true;
+
+  doDist = false;
+
+  passthru.entrypoint = "zigbee2mqtt-networkmap.js";
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    changelog = "https://github.com/azuwis/zigbee2mqtt-networkmap/releases/tag/v${version}";
+    description = "Home Assistant Custom Card to show Zigbee2mqtt network map";
+    homepage = "https://github.com/azuwis/zigbee2mqtt-networkmap";
+    maintainers = with maintainers; [ azuwis ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3c331d76a5f..5e835e45dd48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11602,8 +11602,10 @@ with pkgs;
     inherit (home-assistant.python.pkgs) callPackage;
     directory = ../servers/home-assistant/custom-components;
   });
-  home-assistant-custom-lovelace-modules = lib.recurseIntoAttrs
-    (callPackage ../servers/home-assistant/custom-lovelace-modules {});
+  home-assistant-custom-lovelace-modules = lib.recurseIntoAttrs (lib.packagesFromDirectoryRecursive {
+    inherit callPackage;
+    directory = ../servers/home-assistant/custom-lovelace-modules;
+  });
 
   home-assistant-cli = callPackage ../servers/home-assistant/cli.nix { };
 
