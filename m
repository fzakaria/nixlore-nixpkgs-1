From: "qweered" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace gitUpdater with nix-update-script (part 1)
Date: Wed, 19 Feb 2025 01:06:42 +0000
Message-ID: <383218.patch.f07619e43b66@nixpkgs.nixlore.dev>
In-Reply-To: <383218@nixpkgs.nixlore.dev>
References: <383218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383218/commits/f07619e43b6665b3dd7e0efbe8d320887de1b655
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/codeium/default.nix  | 4 ++--
 .../elisp-packages/manual-packages/idris2-mode/package.nix    | 4 ++--
 pkgs/applications/misc/ausweisapp/default.nix                 | 4 ++--
 pkgs/applications/misc/kiwix/tools.nix                        | 4 ++--
 pkgs/applications/misc/slstatus/default.nix                   | 4 ++--
 pkgs/applications/misc/zathura/core/default.nix               | 4 ++--
 pkgs/applications/networking/cloudflared/default.nix          | 4 ++--
 pkgs/applications/science/math/mpsolve/default.nix            | 4 ++--
 pkgs/applications/system/timed/default.nix                    | 4 ++--
 pkgs/applications/version-management/git-review/default.nix   | 4 ++--
 pkgs/applications/video/mpv/scripts/mpris.nix                 | 4 ++--
 pkgs/applications/video/mpv/scripts/thumbnail.nix             | 4 ++--
 pkgs/applications/video/mpv/scripts/uosc.nix                  | 4 ++--
 pkgs/by-name/_9/_9pfs/package.nix                             | 4 ++--
 pkgs/by-name/a2/a2jmidid/package.nix                          | 4 ++--
 pkgs/by-name/ab/abuild/package.nix                            | 4 ++--
 pkgs/by-name/ai/aisleriot/package.nix                         | 4 ++--
 pkgs/by-name/ar/arp-scan-rs/package.nix                       | 4 ++--
 pkgs/by-name/as/ascii/package.nix                             | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix       | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-datetime/package.nix        | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-display/package.nix         | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-messages/package.nix        | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-power/package.nix           | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-session/package.nix         | 4 ++--
 pkgs/by-name/ay/ayatana-indicator-sound/package.nix           | 4 ++--
 pkgs/by-name/ba/badchars/package.nix                          | 4 ++--
 pkgs/by-name/bl/blockattack/package.nix                       | 4 ++--
 pkgs/by-name/bl/bluez-alsa/package.nix                        | 4 ++--
 pkgs/by-name/bu/buteo-syncfw/package.nix                      | 4 ++--
 pkgs/by-name/cl/cloud-utils/package.nix                       | 4 ++--
 pkgs/by-name/co/colloid-icon-theme/package.nix                | 4 ++--
 pkgs/by-name/co/coost/package.nix                             | 4 ++--
 pkgs/by-name/cp/cppcheck/package.nix                          | 4 ++--
 pkgs/by-name/db/dbus-cpp/package.nix                          | 4 ++--
 pkgs/by-name/dr/dracut/package.nix                            | 4 ++--
 pkgs/by-name/dt/dtrx/package.nix                              | 4 ++--
 pkgs/by-name/en/endeavour/package.nix                         | 4 ++--
 pkgs/by-name/en/entwine/package.nix                           | 4 ++--
 pkgs/by-name/et/ethercat/package.nix                          | 4 ++--
 pkgs/by-name/fa/famistudio/package.nix                        | 4 ++--
 pkgs/by-name/fb/fbmenugen/package.nix                         | 4 ++--
 pkgs/by-name/fl/fluent-gtk-theme/package.nix                  | 4 ++--
 pkgs/by-name/fn/fnott/package.nix                             | 4 ++--
 pkgs/by-name/ge/geticons/package.nix                          | 4 ++--
 pkgs/by-name/gp/gpodder/package.nix                           | 4 ++--
 pkgs/by-name/gr/graphite-gtk-theme/package.nix                | 4 ++--
 pkgs/by-name/gr/greed/package.nix                             | 4 ++--
 pkgs/by-name/gx/gxml/package.nix                              | 4 ++--
 pkgs/by-name/ho/hostmux/package.nix                           | 4 ++--
 pkgs/by-name/hw/hwinfo/package.nix                            | 4 ++--
 pkgs/by-name/jw/jwt-cli/package.nix                           | 4 ++--
 pkgs/by-name/ke/keyscope/package.nix                          | 4 ++--
 pkgs/by-name/ko/kokkos/package.nix                            | 4 ++--
 pkgs/by-name/lc/lcevcdec/package.nix                          | 4 ++--
 pkgs/by-name/li/libayatana-common/package.nix                 | 4 ++--
 pkgs/by-name/li/libgedit-amtk/package.nix                     | 4 ++--
 pkgs/by-name/li/libgedit-gtksourceview/package.nix            | 4 ++--
 pkgs/by-name/li/liquidprompt/package.nix                      | 4 ++--
 pkgs/by-name/lu/luau/package.nix                              | 4 ++--
 pkgs/by-name/ma/marwaita-mint/package.nix                     | 4 ++--
 pkgs/by-name/ma/marwaita-orange/package.nix                   | 4 ++--
 pkgs/by-name/ma/marwaita-red/package.nix                      | 4 ++--
 pkgs/by-name/ma/marwaita-teal/package.nix                     | 4 ++--
 pkgs/by-name/ma/marwaita-yellow/package.nix                   | 4 ++--
 pkgs/by-name/ma/marwaita/package.nix                          | 4 ++--
 pkgs/by-name/ma/matcha-gtk-theme/package.nix                  | 4 ++--
 pkgs/by-name/mi/mission-planner/package.nix                   | 4 ++--
 pkgs/by-name/mk/mkcal/package.nix                             | 4 ++--
 pkgs/by-name/mo/mojave-gtk-theme/package.nix                  | 4 ++--
 pkgs/by-name/mo/moodle-dl/package.nix                         | 4 ++--
 pkgs/by-name/ne/net-cpp/package.nix                           | 4 ++--
 pkgs/by-name/ni/nix-prefetch/package.nix                      | 4 ++--
 pkgs/by-name/nu/numix-gtk-theme/package.nix                   | 4 ++--
 pkgs/by-name/nu/numix-icon-theme-circle/package.nix           | 4 ++--
 pkgs/by-name/nu/numix-icon-theme-square/package.nix           | 4 ++--
 pkgs/by-name/pc/pc/package.nix                                | 4 ++--
 pkgs/by-name/pe/pegtl/package.nix                             | 4 ++--
 pkgs/by-name/pe/persistent-cache-cpp/package.nix              | 4 ++--
 pkgs/by-name/pf/pfetch/package.nix                            | 4 ++--
 pkgs/by-name/ph/photini/package.nix                           | 4 ++--
 pkgs/by-name/pi/picotool/package.nix                          | 4 ++--
 pkgs/by-name/pl/platform-folders/package.nix                  | 4 ++--
 pkgs/by-name/pm/pmbootstrap/package.nix                       | 4 ++--
 pkgs/by-name/pr/process-cpp/package.nix                       | 4 ++--
 pkgs/by-name/pr/properties-cpp/package.nix                    | 4 ++--
 pkgs/by-name/qo/qogir-icon-theme/package.nix                  | 4 ++--
 pkgs/by-name/qo/qogir-theme/package.nix                       | 4 ++--
 pkgs/by-name/r1/r128gain/package.nix                          | 4 ++--
 pkgs/by-name/re/reversal-icon-theme/package.nix               | 4 ++--
 pkgs/by-name/re/revup/package.nix                             | 4 ++--
 pkgs/by-name/rp/rpiboot/package.nix                           | 4 ++--
 pkgs/by-name/rt/rtabmap/package.nix                           | 4 ++--
 pkgs/by-name/ru/runelite/package.nix                          | 4 ++--
 pkgs/by-name/sa/sailfish-access-control/package.nix           | 4 ++--
 pkgs/by-name/sa/sanjuuni/package.nix                          | 4 ++--
 pkgs/by-name/se/serpl/package.nix                             | 4 ++--
 pkgs/by-name/sm/smap/package.nix                              | 4 ++--
 pkgs/by-name/so/sov/package.nix                               | 4 ++--
 pkgs/by-name/sw/sweet-nova/package.nix                        | 4 ++--
 pkgs/by-name/ub/ubports-click/package.nix                     | 4 ++--
 pkgs/by-name/un/unblob/package.nix                            | 4 ++--
 pkgs/by-name/un/unbook/package.nix                            | 4 ++--
 pkgs/by-name/up/upscaler/package.nix                          | 4 ++--
 pkgs/by-name/vi/vimix-gtk-themes/package.nix                  | 4 ++--
 pkgs/by-name/vi/vimix-icon-theme/package.nix                  | 4 ++--
 pkgs/by-name/wa/waycorner/package.nix                         | 4 ++--
 pkgs/by-name/wh/whitesur-gtk-theme/package.nix                | 4 ++--
 pkgs/by-name/wl/wl-kbptr/package.nix                          | 4 ++--
 pkgs/by-name/wl/wlogout/package.nix                           | 4 ++--
 pkgs/by-name/xd/xdgmenumaker/package.nix                      | 4 ++--
 pkgs/by-name/xs/xsct/package.nix                              | 4 ++--
 pkgs/by-name/zc/zchunk/package.nix                            | 4 ++--
 pkgs/by-name/zs/zsh-you-should-use/package.nix                | 4 ++--
 pkgs/data/icons/numix-icon-theme/default.nix                  | 4 ++--
 pkgs/data/icons/papirus-icon-theme/default.nix                | 4 ++--
 pkgs/data/icons/tela-circle-icon-theme/default.nix            | 4 ++--
 pkgs/data/icons/zafiro-icons/default.nix                      | 4 ++--
 pkgs/data/themes/colloid-kde/default.nix                      | 4 ++--
 pkgs/data/themes/graphite-kde-theme/default.nix               | 4 ++--
 pkgs/data/themes/layan-kde/default.nix                        | 4 ++--
 pkgs/data/themes/whitesur-kde/default.nix                     | 4 ++--
 .../lomiri/applications/lomiri-mediaplayer-app/default.nix    | 4 ++--
 .../lomiri/applications/lomiri-system-settings/default.nix    | 4 ++--
 pkgs/desktops/lomiri/applications/lomiri/default.nix          | 4 ++--
 pkgs/desktops/lomiri/applications/morph-browser/default.nix   | 4 ++--
 pkgs/desktops/lomiri/data/lomiri-schemas/default.nix          | 4 ++--
 pkgs/desktops/lomiri/data/lomiri-session/default.nix          | 4 ++--
 pkgs/desktops/lomiri/data/lomiri-sounds/default.nix           | 4 ++--
 pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix       | 4 ++--
 pkgs/desktops/lomiri/data/suru-icon-theme/default.nix         | 4 ++--
 pkgs/desktops/lomiri/development/deviceinfo/default.nix       | 4 ++--
 pkgs/desktops/lomiri/development/geonames/default.nix         | 4 ++--
 pkgs/desktops/lomiri/development/gmenuharness/default.nix     | 4 ++--
 pkgs/desktops/lomiri/development/libusermetrics/default.nix   | 4 ++--
 pkgs/desktops/lomiri/development/lomiri-api/default.nix       | 4 ++--
 .../desktops/lomiri/development/lomiri-app-launch/default.nix | 4 ++--
 pkgs/desktops/lomiri/development/trust-store/default.nix      | 4 ++--
 pkgs/desktops/lomiri/development/u1db-qt/default.nix          | 4 ++--
 pkgs/desktops/lomiri/qml/lomiri-action-api/default.nix        | 4 ++--
 pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix     | 4 ++--
 .../lomiri/qml/lomiri-settings-components/default.nix         | 4 ++--
 pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix         | 4 ++--
 pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix        | 4 ++--
 pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix          | 4 ++--
 pkgs/desktops/lomiri/services/biometryd/default.nix           | 4 ++--
 pkgs/desktops/lomiri/services/hfd-service/default.nix         | 4 ++--
 pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix  | 4 ++--
 .../lomiri/services/lomiri-download-manager/default.nix       | 4 ++--
 .../lomiri/services/lomiri-history-service/default.nix        | 4 ++--
 .../lomiri/services/lomiri-indicator-network/default.nix      | 4 ++--
 pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix | 4 ++--
 .../lomiri/services/lomiri-telephony-service/default.nix      | 4 ++--
 pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix  | 4 ++--
 .../lomiri/services/lomiri-url-dispatcher/default.nix         | 4 ++--
 pkgs/desktops/lomiri/services/mediascanner2/default.nix       | 4 ++--
 pkgs/desktops/lxde/core/lxtask/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/compton-conf/default.nix                   | 4 ++--
 pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix               | 4 ++--
 pkgs/desktops/lxqt/libfm-qt/default.nix                       | 4 ++--
 pkgs/desktops/lxqt/liblxqt/default.nix                        | 4 ++--
 pkgs/desktops/lxqt/libqtxdg/default.nix                       | 4 ++--
 pkgs/desktops/lxqt/libsysstat/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lximage-qt/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lxqt-about/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lxqt-admin/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lxqt-archiver/default.nix                  | 4 ++--
 pkgs/desktops/lxqt/lxqt-build-tools/default.nix               | 4 ++--
 pkgs/desktops/lxqt/lxqt-config/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/lxqt-globalkeys/default.nix                | 4 ++--
 pkgs/desktops/lxqt/lxqt-menu-data/default.nix                 | 4 ++--
 pkgs/desktops/lxqt/lxqt-notificationd/default.nix             | 4 ++--
 pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix           | 4 ++--
 pkgs/desktops/lxqt/lxqt-panel/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lxqt-policykit/default.nix                 | 4 ++--
 pkgs/desktops/lxqt/lxqt-powermanagement/default.nix           | 4 ++--
 pkgs/desktops/lxqt/lxqt-qtplugin/default.nix                  | 4 ++--
 pkgs/desktops/lxqt/lxqt-runner/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/lxqt-session/default.nix                   | 4 ++--
 pkgs/desktops/lxqt/lxqt-sudo/default.nix                      | 4 ++--
 pkgs/desktops/lxqt/lxqt-themes/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/lxqt-wayland-session/default.nix           | 4 ++--
 pkgs/desktops/lxqt/obconf-qt/default.nix                      | 4 ++--
 pkgs/desktops/lxqt/pavucontrol-qt/default.nix                 | 4 ++--
 pkgs/desktops/lxqt/pcmanfm-qt/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/qlipper/default.nix                        | 4 ++--
 pkgs/desktops/lxqt/qps/default.nix                            | 4 ++--
 pkgs/desktops/lxqt/qterminal/default.nix                      | 4 ++--
 pkgs/desktops/lxqt/qtermwidget/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/qtxdg-tools/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/screengrab/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix        | 4 ++--
 pkgs/desktops/mate/mate-tweak/default.nix                     | 4 ++--
 pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix         | 4 ++--
 pkgs/development/libraries/libiodata/default.nix              | 4 ++--
 pkgs/development/libraries/libproxy/default.nix               | 4 ++--
 pkgs/development/libraries/libqofono/default.nix              | 4 ++--
 pkgs/development/libraries/qmenumodel/default.nix             | 4 ++--
 pkgs/development/libraries/yaml-cpp/default.nix               | 4 ++--
 pkgs/development/ocaml-modules/angstrom/default.nix           | 4 ++--
 pkgs/development/ocaml-modules/earlybird/default.nix          | 4 ++--
 pkgs/development/ocaml-modules/mdx/default.nix                | 4 ++--
 pkgs/development/ocaml-modules/patch/default.nix              | 4 ++--
 pkgs/development/ocaml-modules/raylib/default.nix             | 4 ++--
 pkgs/development/perl-modules/WWW-YoutubeViewer/default.nix   | 4 ++--
 .../development/perl-modules/strip-nondeterminism/default.nix | 4 ++--
 pkgs/development/python-modules/cobble/default.nix            | 4 ++--
 pkgs/development/python-modules/exiv2/default.nix             | 4 ++--
 pkgs/development/python-modules/funk/default.nix              | 4 ++--
 pkgs/development/python-modules/jsonslicer/default.nix        | 4 ++--
 pkgs/development/python-modules/mammoth/default.nix           | 4 ++--
 pkgs/development/python-modules/markitdown/default.nix        | 4 ++--
 .../development/python-modules/orange-canvas-core/default.nix | 4 ++--
 .../development/python-modules/orange-widget-base/default.nix | 4 ++--
 pkgs/development/python-modules/orange3/default.nix           | 4 ++--
 pkgs/development/python-modules/precisely/default.nix         | 4 ++--
 pkgs/development/python-modules/tempman/default.nix           | 4 ++--
 pkgs/development/python-modules/trubar/default.nix            | 4 ++--
 pkgs/development/python-modules/xmpppy/default.nix            | 4 ++--
 pkgs/development/tools/analysis/clazy/default.nix             | 4 ++--
 .../development/tools/ocaml/ocaml-recovery-parser/default.nix | 4 ++--
 pkgs/games/legendary-gl/default.nix                           | 4 ++--
 pkgs/games/openxray/default.nix                               | 4 ++--
 pkgs/servers/sql/postgresql/ext/pg_libversion.nix             | 4 ++--
 pkgs/servers/tang/default.nix                                 | 4 ++--
 pkgs/tools/games/alice-tools/default.nix                      | 4 ++--
 226 files changed, 452 insertions(+), 452 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
index bb6ad95c94b5..dad898852830 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/codeium/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   melpaBuild,
   replaceVars,
-  gitUpdater,
+  nix-update-script,
 }:
 
 melpaBuild {
@@ -24,7 +24,7 @@ melpaBuild {
     })
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Free, ultrafast Copilot alternative for Emacs";
diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix
index 3901b4afcc17..150ab9eeaea4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/idris2-mode/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   melpaBuild,
   prop-menu,
-  gitUpdater,
+  nix-update-script,
 }:
 
 let
@@ -24,7 +24,7 @@ melpaBuild {
     prop-menu
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/idris-community/idris2-mode";
diff --git a/pkgs/applications/misc/ausweisapp/default.nix b/pkgs/applications/misc/ausweisapp/default.nix
index c20def2cadc9..080b0c456f9c 100644
--- a/pkgs/applications/misc/ausweisapp/default.nix
+++ b/pkgs/applications/misc/ausweisapp/default.nix
@@ -12,7 +12,7 @@
   qttools,
   qtwayland,
   qtwebsockets,
-  gitUpdater,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ausweisapp";
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
       command = "QT_QPA_PLATFORM=offscreen ${finalAttrs.meta.mainProgram} --version";
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/applications/misc/kiwix/tools.nix b/pkgs/applications/misc/kiwix/tools.nix
index e8564a7ff77b..0683f8e0c1a5 100644
--- a/pkgs/applications/misc/kiwix/tools.nix
+++ b/pkgs/applications/misc/kiwix/tools.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   icu,
   libkiwix,
   meson,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libkiwix
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Command line Kiwix tools: kiwix-serve, kiwix-manage, ..";
diff --git a/pkgs/applications/misc/slstatus/default.nix b/pkgs/applications/misc/slstatus/default.nix
index 090c0454def1..486e7387dd73 100644
--- a/pkgs/applications/misc/slstatus/default.nix
+++ b/pkgs/applications/misc/slstatus/default.nix
@@ -10,7 +10,7 @@
   conf ? null,
   patches ? [ ],
   # update script dependencies
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
 
   installFlags = [ "PREFIX=$(out)" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://tools.suckless.org/slstatus/";
diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index 899e1ee92fba..7234f40a54fc 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -6,7 +6,7 @@
   ninja,
   wrapGAppsHook3,
   pkg-config,
-  gitUpdater,
+  nix-update-script,
   appstream-glib,
   json-glib,
   desktop-file-utils,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = !stdenv.hostPlatform.isDarwin;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://pwmt.org/projects/zathura";
diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index 9c0addbf085d..59e157ff3e26 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -3,7 +3,7 @@
 , buildGoModule
 , fetchFromGitHub
 , callPackage
-, gitUpdater
+, nix-update-script
 }:
 
 buildGoModule rec {
@@ -73,7 +73,7 @@ buildGoModule rec {
 
   passthru = {
     tests.simple = callPackage ./tests.nix { inherit version; };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/applications/science/math/mpsolve/default.nix b/pkgs/applications/science/math/mpsolve/default.nix
index ae6b25568e92..07aed24b904c 100644
--- a/pkgs/applications/science/math/mpsolve/default.nix
+++ b/pkgs/applications/science/math/mpsolve/default.nix
@@ -4,7 +4,7 @@
 , autoreconfHook
 , bison
 , flex
-, gitUpdater
+, nix-update-script
 , gmp
 , gtk3
 , pkg-config
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtbase
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://numpi.dm.unipi.it/scientific-computing-libraries/mpsolve/";
diff --git a/pkgs/applications/system/timed/default.nix b/pkgs/applications/system/timed/default.nix
index 52f5f0c87efb..a29574ceb049 100644
--- a/pkgs/applications/system/timed/default.nix
+++ b/pkgs/applications/system/timed/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   testers,
   libiodata,
   pcre-cpp,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       # Version fields exclude patch-level
diff --git a/pkgs/applications/version-management/git-review/default.nix b/pkgs/applications/version-management/git-review/default.nix
index ac6d7879e2bf..87d60532e45a 100644
--- a/pkgs/applications/version-management/git-review/default.nix
+++ b/pkgs/applications/version-management/git-review/default.nix
@@ -5,7 +5,7 @@
   pbr,
   requests,
   setuptools,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonApplication rec {
@@ -45,7 +45,7 @@ buildPythonApplication rec {
 
   pythonImportsCheck = [ "git_review" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Tool to submit code to Gerrit";
diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
index fbb1a8f68583..9b59a632729a 100644
--- a/pkgs/applications/video/mpv/scripts/mpris.nix
+++ b/pkgs/applications/video/mpv/scripts/mpris.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   pkg-config,
   glib,
   mpv-unwrapped,
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     rev = version;
     hash = "sha256-vZIO6ILatIWa9nJYOp4AMKwvaZLahqYWRLMDOizyBI0=";
   };
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   nativeBuildInputs = [ pkg-config ];
 
diff --git a/pkgs/applications/video/mpv/scripts/thumbnail.nix b/pkgs/applications/video/mpv/scripts/thumbnail.nix
index fc37b1a50dea..03dcd7a67d67 100644
--- a/pkgs/applications/video/mpv/scripts/thumbnail.nix
+++ b/pkgs/applications/video/mpv/scripts/thumbnail.nix
@@ -2,7 +2,7 @@
   lib,
   buildLua,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   python3,
 }:
 
@@ -16,7 +16,7 @@ buildLua rec {
     rev = version;
     sha256 = "sha256-nflavx25skLj9kitneL6Uz3zI2DyMMhQC595npofzbQ=";
   };
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   nativeBuildInputs = [ python3 ];
   postPatch = "patchShebangs concat_files.py";
diff --git a/pkgs/applications/video/mpv/scripts/uosc.nix b/pkgs/applications/video/mpv/scripts/uosc.nix
index 2838dd5e4942..43bf57ea8f48 100644
--- a/pkgs/applications/video/mpv/scripts/uosc.nix
+++ b/pkgs/applications/video/mpv/scripts/uosc.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   makeFontsConf,
   buildLua,
   buildGoModule,
@@ -18,7 +18,7 @@ buildLua (finalAttrs: {
     rev = finalAttrs.version;
     hash = "sha256-UbSEJGlLSX5wZpfj+Cb3LfWw17pnjxIJUNtP8dclKoU=";
   };
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   tools = buildGoModule {
     pname = "uosc-bin";
diff --git a/pkgs/by-name/_9/_9pfs/package.nix b/pkgs/by-name/_9/_9pfs/package.nix
index 7305505aecb2..13c981760f43 100644
--- a/pkgs/by-name/_9/_9pfs/package.nix
+++ b/pkgs/by-name/_9/_9pfs/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   fuse,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ fuse ];
   enableParallelBuilding = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/ftrvxmtrx/9pfs";
diff --git a/pkgs/by-name/a2/a2jmidid/package.nix b/pkgs/by-name/a2/a2jmidid/package.nix
index 10b2fa3fe9b2..8dc051d04659 100644
--- a/pkgs/by-name/a2/a2jmidid/package.nix
+++ b/pkgs/by-name/a2/a2jmidid/package.nix
@@ -10,7 +10,7 @@
   python3Packages,
   meson,
   ninja,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     substituteInPlace $out/bin/a2j --replace "a2j_control" "$out/bin/a2j_control"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Daemon for exposing legacy ALSA sequencer applications in JACK MIDI system";
diff --git a/pkgs/by-name/ab/abuild/package.nix b/pkgs/by-name/ab/abuild/package.nix
index 33d2495bbcab..8fa52ea34745 100644
--- a/pkgs/by-name/ab/abuild/package.nix
+++ b/pkgs/by-name/ab/abuild/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   makeWrapper,
   pkg-config,
   file,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Alpine Linux build tools";
diff --git a/pkgs/by-name/ai/aisleriot/package.nix b/pkgs/by-name/ai/aisleriot/package.nix
index edc4e0c7d69f..cacbc453b4e3 100644
--- a/pkgs/by-name/ai/aisleriot/package.nix
+++ b/pkgs/by-name/ai/aisleriot/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   pkg-config,
   itstool,
   gtk3,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [ "-Dtheme_kde=false" ];
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/ar/arp-scan-rs/package.nix b/pkgs/by-name/ar/arp-scan-rs/package.nix
index 946d12ae0189..356c7b0d001d 100644
--- a/pkgs/by-name/ar/arp-scan-rs/package.nix
+++ b/pkgs/by-name/ar/arp-scan-rs/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   rustPlatform,
   versionCheckHook,
 }:
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage rec {
 
   doInstallCheck = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "ARP scan tool for fast local network scans";
diff --git a/pkgs/by-name/as/ascii/package.nix b/pkgs/by-name/as/ascii/package.nix
index 699b65083a90..71805a79979d 100644
--- a/pkgs/by-name/as/ascii/package.nix
+++ b/pkgs/by-name/as/ascii/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   asciidoctor,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -vp "$out/bin" "$out/share/man/man1"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Interactive ASCII name and synonym chart";
diff --git a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
index 451aade5bc9d..89a6d7b72438 100644
--- a/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-bluetooth/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   cmake,
   gettext,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
         "lomiri"
       ];
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests.vm = nixosTests.ayatana-indicators;
   };
 
diff --git a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
index 90c5fb5a2581..218a635087aa 100644
--- a/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-datetime/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   ayatana-indicator-messages,
   cmake,
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       inherit (nixosTests) ayatana-indicators;
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ay/ayatana-indicator-display/package.nix b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
index 2bc786818554..776b52c7a43b 100644
--- a/pkgs/by-name/ay/ayatana-indicator-display/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-display/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  gitUpdater,
+  nix-update-script,
   fetchFromGitHub,
   nixosTests,
   accountsservice,
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     tests.vm = nixosTests.ayatana-indicators;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
index d217e3c199bd..bdd5f4d8d613 100644
--- a/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-messages/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   testers,
   accountsservice,
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       vm = nixosTests.ayatana-indicators;
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ay/ayatana-indicator-power/package.nix b/pkgs/by-name/ay/ayatana-indicator-power/package.nix
index 1b9b16d5bc3b..bd0520152e54 100644
--- a/pkgs/by-name/ay/ayatana-indicator-power/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-power/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  gitUpdater,
+  nix-update-script,
   fetchFromGitHub,
   nixosTests,
   cmake,
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     tests.vm = nixosTests.ayatana-indicators;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ay/ayatana-indicator-session/package.nix b/pkgs/by-name/ay/ayatana-indicator-session/package.nix
index e6a2c4737bd4..02feddd146d6 100644
--- a/pkgs/by-name/ay/ayatana-indicator-session/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-session/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   cmake,
   dbus,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     tests.vm = nixosTests.ayatana-indicators;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ay/ayatana-indicator-sound/package.nix b/pkgs/by-name/ay/ayatana-indicator-sound/package.nix
index 75b51ff64a0c..dfd4c5ea40e5 100644
--- a/pkgs/by-name/ay/ayatana-indicator-sound/package.nix
+++ b/pkgs/by-name/ay/ayatana-indicator-sound/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  gitUpdater,
+  nix-update-script,
   fetchFromGitHub,
   nixosTests,
   accountsservice,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     tests.vm = nixosTests.ayatana-indicators;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ba/badchars/package.nix b/pkgs/by-name/ba/badchars/package.nix
index a127cdc3e473..1a87f701d290 100644
--- a/pkgs/by-name/ba/badchars/package.nix
+++ b/pkgs/by-name/ba/badchars/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   python3,
 }:
 
@@ -22,7 +22,7 @@ python3.pkgs.buildPythonApplication rec {
   # no tests are available and it can't be imported (it's only a script, not a module)
   doCheck = false;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "HEX badchar generator for different programming languages";
diff --git a/pkgs/by-name/bl/blockattack/package.nix b/pkgs/by-name/bl/blockattack/package.nix
index 961844da41bd..367eab02ce60 100644
--- a/pkgs/by-name/bl/blockattack/package.nix
+++ b/pkgs/by-name/bl/blockattack/package.nix
@@ -8,7 +8,7 @@
   cmake,
   fetchFromGitHub,
   gettext,
-  gitUpdater,
+  nix-update-script,
   ninja,
   physfs,
   pkg-config,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
index 8b144b85c781..05ac30cdade3 100644
--- a/pkgs/by-name/bl/bluez-alsa/package.nix
+++ b/pkgs/by-name/bl/bluez-alsa/package.nix
@@ -8,7 +8,7 @@
   dbus,
   fdk_aac,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   glib,
   libbsd,
   ncurses,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.withFeatureAs true "dbusconfdir" "${placeholder "out"}/share/dbus-1/system.d")
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/Arkq/bluez-alsa";
diff --git a/pkgs/by-name/bu/buteo-syncfw/package.nix b/pkgs/by-name/bu/buteo-syncfw/package.nix
index fe6b23747b57..83d794a259e7 100644
--- a/pkgs/by-name/bu/buteo-syncfw/package.nix
+++ b/pkgs/by-name/bu/buteo-syncfw/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   testers,
   dbus,
   doxygen,
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       # Version is hardcoded to 1.0.0
diff --git a/pkgs/by-name/cl/cloud-utils/package.nix b/pkgs/by-name/cl/cloud-utils/package.nix
index c649cdc2396a..18493ce91cd0 100644
--- a/pkgs/by-name/cl/cloud-utils/package.nix
+++ b/pkgs/by-name/cl/cloud-utils/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   makeWrapper,
   gawk,
   gnused,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Useful set of utilities for interacting with a cloud";
diff --git a/pkgs/by-name/co/colloid-icon-theme/package.nix b/pkgs/by-name/co/colloid-icon-theme/package.nix
index 03b93d6848cd..1c88765c5ef3 100644
--- a/pkgs/by-name/co/colloid-icon-theme/package.nix
+++ b/pkgs/by-name/co/colloid-icon-theme/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gtk3,
   hicolor-icon-theme,
   jdupes,
@@ -86,7 +86,7 @@ lib.checkListOfEnum "${pname}: scheme variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Colloid icon theme";
diff --git a/pkgs/by-name/co/coost/package.nix b/pkgs/by-name/co/coost/package.nix
index 9b07ee0aca15..74de91372c2e 100644
--- a/pkgs/by-name/co/coost/package.nix
+++ b/pkgs/by-name/co/coost/package.nix
@@ -5,7 +5,7 @@
   cmake,
   curl,
   openssl,
-  gitUpdater,
+  nix-update-script,
   withCurl ? true,
   withOpenSSL ? true,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "dev"
   ];
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Tiny boost library in C++11";
diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
index 7e57a23270e8..8e74f13dc180 100644
--- a/pkgs/by-name/cp/cppcheck/package.nix
+++ b/pkgs/by-name/cp/cppcheck/package.nix
@@ -16,7 +16,7 @@
   pcre,
 
   versionCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -106,7 +106,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/db/dbus-cpp/package.nix b/pkgs/by-name/db/dbus-cpp/package.nix
index b9ab77c35dd5..3b6b92e116da 100644
--- a/pkgs/by-name/db/dbus-cpp/package.nix
+++ b/pkgs/by-name/db/dbus-cpp/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   boost186,
   cmake,
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
index 071a70095adf..1de34dd2057b 100644
--- a/pkgs/by-name/dr/dracut/package.nix
+++ b/pkgs/by-name/dr/dracut/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   makeBinaryWrapper,
   pkg-config,
   asciidoc,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     }
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/dracutdevs/dracut/wiki";
diff --git a/pkgs/by-name/dt/dtrx/package.nix b/pkgs/by-name/dt/dtrx/package.nix
index 837f434fb981..972215d14a3f 100644
--- a/pkgs/by-name/dt/dtrx/package.nix
+++ b/pkgs/by-name/dt/dtrx/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   python3Packages,
   gnutar,
   unzip,
@@ -59,7 +59,7 @@ python3Packages.buildPythonApplication rec {
 
   nativeBuildInputs = [ python3Packages.invoke ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Do The Right Extraction: A tool for taking the hassle out of extracting archives";
diff --git a/pkgs/by-name/en/endeavour/package.nix b/pkgs/by-name/en/endeavour/package.nix
index 165910b5b536..dd913fa92815 100644
--- a/pkgs/by-name/en/endeavour/package.nix
+++ b/pkgs/by-name/en/endeavour/package.nix
@@ -18,7 +18,7 @@
   evolution-data-server-gtk4,
   libical,
   itstool,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
   ];
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/en/entwine/package.nix b/pkgs/by-name/en/entwine/package.nix
index 6331900b107c..ad19d1b7e877 100644
--- a/pkgs/by-name/en/entwine/package.nix
+++ b/pkgs/by-name/en/entwine/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   cmake,
   pdal,
   curl,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     cmake
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Point cloud organization for massive datasets";
diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 0ecf05010013..7df16c229cdd 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -4,7 +4,7 @@
   pkg-config,
   stdenv,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "ethercat";
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-kernel=no"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "IgH EtherCAT Master for Linux";
diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index 76b1bb156199..077a3975cf31 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -14,7 +14,7 @@
   portaudio,
   rtmidi,
   _experimental-update-script-combinators,
-  gitUpdater,
+  nix-update-script,
 }:
 
 let
@@ -153,7 +153,7 @@ buildDotnetModule (finalAttrs: {
   '';
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
-    (gitUpdater { }).command
+    (nix-update-script { }).command
     (finalAttrs.passthru.fetch-deps)
   ];
 
diff --git a/pkgs/by-name/fb/fbmenugen/package.nix b/pkgs/by-name/fb/fbmenugen/package.nix
index 1b6d303f07dd..d99da84c6ab6 100644
--- a/pkgs/by-name/fb/fbmenugen/package.nix
+++ b/pkgs/by-name/fb/fbmenugen/package.nix
@@ -8,7 +8,7 @@
   substituteAll,
   xorg,
   wrapGAppsHook3,
-  gitUpdater,
+  nix-update-script,
 }:
 
 perlPackages.buildPerlPackage rec {
@@ -67,7 +67,7 @@ perlPackages.buildPerlPackage rec {
     wrapProgram "$out/bin/${pname}" --prefix PERL5LIB : "$PERL5LIB"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/trizen/fbmenugen";
diff --git a/pkgs/by-name/fl/fluent-gtk-theme/package.nix b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
index 137f8a92dd1b..3807b6142c88 100644
--- a/pkgs/by-name/fl/fluent-gtk-theme/package.nix
+++ b/pkgs/by-name/fl/fluent-gtk-theme/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gnome-themes-extra,
   gtk-engine-murrine,
   jdupes,
@@ -98,7 +98,7 @@ lib.checkListOfEnum "${pname}: theme variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = {
       description = "Fluent design gtk theme";
diff --git a/pkgs/by-name/fn/fnott/package.nix b/pkgs/by-name/fn/fnott/package.nix
index 77d998ea5929..ab98a02e2dc8 100644
--- a/pkgs/by-name/fn/fnott/package.nix
+++ b/pkgs/by-name/fn/fnott/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  gitUpdater,
+  nix-update-script,
   fetchFromGitea,
   pkg-config,
   meson,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     fcft
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://codeberg.org/dnkl/fnott";
diff --git a/pkgs/by-name/ge/geticons/package.nix b/pkgs/by-name/ge/geticons/package.nix
index 35b194e561b6..1fd5d465b100 100644
--- a/pkgs/by-name/ge/geticons/package.nix
+++ b/pkgs/by-name/ge/geticons/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromSourcehut,
-  gitUpdater,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -18,7 +18,7 @@ rustPlatform.buildRustPackage rec {
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-V3e3boIzn76irAfn9fF9MycPRAWorUUSD/CUZhgKv0E=";
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "CLI utility to get icons for apps on your system or other generic icons by name";
diff --git a/pkgs/by-name/gp/gpodder/package.nix b/pkgs/by-name/gp/gpodder/package.nix
index adad02f16cb7..5cedea1b4139 100644
--- a/pkgs/by-name/gp/gpodder/package.nix
+++ b/pkgs/by-name/gp/gpodder/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   glibcLocales,
   adwaita-icon-theme,
   gobject-introspection,
@@ -84,7 +84,7 @@ python311Packages.buildPythonApplication rec {
 
   makeWrapperArgs = [ "--suffix PATH : ${lib.makeBinPath [ xdg-utils ]}" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Podcatcher written in python";
diff --git a/pkgs/by-name/gr/graphite-gtk-theme/package.nix b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
index 1cfef4fcfaaf..8156eab77a34 100644
--- a/pkgs/by-name/gr/graphite-gtk-theme/package.nix
+++ b/pkgs/by-name/gr/graphite-gtk-theme/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gnome-themes-extra,
   gtk-engine-murrine,
   jdupes,
@@ -121,7 +121,7 @@ lib.checkListOfEnum "${pname}: theme variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Flat Gtk+ theme based on Elegant Design";
diff --git a/pkgs/by-name/gr/greed/package.nix b/pkgs/by-name/gr/greed/package.nix
index 1b55c221fabf..8122b1f6f6b8 100644
--- a/pkgs/by-name/gr/greed/package.nix
+++ b/pkgs/by-name/gr/greed/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   ncurses,
   asciidoctor,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/gx/gxml/package.nix b/pkgs/by-name/gx/gxml/package.nix
index 771c4f6039ea..5c4c491d28cc 100644
--- a/pkgs/by-name/gx/gxml/package.nix
+++ b/pkgs/by-name/gx/gxml/package.nix
@@ -10,7 +10,7 @@
   glib,
   libgee,
   libxml2,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "GXml provides a GObject API for manipulating XML and a Serializable framework from GObject to XML";
diff --git a/pkgs/by-name/ho/hostmux/package.nix b/pkgs/by-name/ho/hostmux/package.nix
index cc3dcf8339bb..2b4e55aa15b5 100644
--- a/pkgs/by-name/ho/hostmux/package.nix
+++ b/pkgs/by-name/ho/hostmux/package.nix
@@ -5,7 +5,7 @@
   installShellFiles,
   openssh,
   tmux,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Small wrapper script for tmux to easily connect to a series of hosts via ssh and open a split pane for each of the hosts";
diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index 15a20ebd10a8..cbcedf6c8f07 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -13,7 +13,7 @@
   writeText,
   runCommand,
   validatePkgConfig,
-  gitUpdater,
+  nix-update-script,
   buildPackages,
   perlPackages,
 }:
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
         '';
       };
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/jw/jwt-cli/package.nix b/pkgs/by-name/jw/jwt-cli/package.nix
index 426027419fe7..a4522b132b50 100644
--- a/pkgs/by-name/jw/jwt-cli/package.nix
+++ b/pkgs/by-name/jw/jwt-cli/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   installShellFiles,
   rustPlatform,
 }:
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage rec {
       | grep -q 'John Doe'
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Super fast CLI tool to decode and encode JWTs";
diff --git a/pkgs/by-name/ke/keyscope/package.nix b/pkgs/by-name/ke/keyscope/package.nix
index 9165234eea67..f4878da83d31 100644
--- a/pkgs/by-name/ke/keyscope/package.nix
+++ b/pkgs/by-name/ke/keyscope/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   openssl,
   pkg-config,
   rustPlatform,
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
   # Test require network access
   doCheck = false;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Key and secret workflow (validation, invalidation, etc.) tool";
diff --git a/pkgs/by-name/ko/kokkos/package.nix b/pkgs/by-name/ko/kokkos/package.nix
index 6560faa0e64c..49b61822a9ac 100644
--- a/pkgs/by-name/ko/kokkos/package.nix
+++ b/pkgs/by-name/ko/kokkos/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   cmake,
   python3,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   doCheck = true;
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "C++ Performance Portability Programming EcoSystem";
diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index 201d76afd5bc..d8a01fd6368e 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   fmt,
   git,
-  gitUpdater,
+  nix-update-script,
   gtest,
   lib,
   makePkgconfigItem,
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
diff --git a/pkgs/by-name/li/libayatana-common/package.nix b/pkgs/by-name/li/libayatana-common/package.nix
index 687917e1bdd3..05aa0cab2013 100644
--- a/pkgs/by-name/li/libayatana-common/package.nix
+++ b/pkgs/by-name/li/libayatana-common/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   glib,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libgedit-amtk/package.nix b/pkgs/by-name/li/libgedit-amtk/package.nix
index 73d3adee7a31..701c97951767 100644
--- a/pkgs/by-name/li/libgedit-amtk/package.nix
+++ b/pkgs/by-name/li/libgedit-amtk/package.nix
@@ -11,7 +11,7 @@
   gobject-introspection,
   gtk-doc,
   docbook-xsl-nons,
-  gitUpdater,
+  nix-update-script,
   dbus,
   xvfb-run,
 }:
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/World/gedit/libgedit-amtk";
diff --git a/pkgs/by-name/li/libgedit-gtksourceview/package.nix b/pkgs/by-name/li/libgedit-gtksourceview/package.nix
index 722c0d19d0a4..38c8f4551e4c 100644
--- a/pkgs/by-name/li/libgedit-gtksourceview/package.nix
+++ b/pkgs/by-name/li/libgedit-gtksourceview/package.nix
@@ -11,7 +11,7 @@
 , glib
 , gtk3
 , shared-mime-info
-, gitUpdater
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     shared-mime-info
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Source code editing widget for GTK";
diff --git a/pkgs/by-name/li/liquidprompt/package.nix b/pkgs/by-name/li/liquidprompt/package.nix
index aec6d5f3fd01..0ee696d14a19 100644
--- a/pkgs/by-name/li/liquidprompt/package.nix
+++ b/pkgs/by-name/li/liquidprompt/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Full-featured & carefully designed adaptive prompt for Bash & Zsh";
diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 532eebdc58ad..d1bef8660098 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  gitUpdater,
+  nix-update-script,
   llvmPackages,
 }:
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     runHook postCheck
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Fast, small, safe, gradually typed embeddable scripting language derived from Lua";
diff --git a/pkgs/by-name/ma/marwaita-mint/package.nix b/pkgs/by-name/ma/marwaita-mint/package.nix
index af733a08135a..87c4b7b076c9 100644
--- a/pkgs/by-name/ma/marwaita-mint/package.nix
+++ b/pkgs/by-name/ma/marwaita-mint/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gdk-pixbuf,
   gtk-engine-murrine,
   gtk_engines,
@@ -37,7 +37,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Variation for marwaita GTK theme based on linux mint color scheme";
diff --git a/pkgs/by-name/ma/marwaita-orange/package.nix b/pkgs/by-name/ma/marwaita-orange/package.nix
index 27b1a42f90f6..a0104052797b 100644
--- a/pkgs/by-name/ma/marwaita-orange/package.nix
+++ b/pkgs/by-name/ma/marwaita-orange/package.nix
@@ -6,7 +6,7 @@
   gtk-engine-murrine,
   gtk_engines,
   librsvg,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Ubuntu Style of Marwaita GTK theme";
diff --git a/pkgs/by-name/ma/marwaita-red/package.nix b/pkgs/by-name/ma/marwaita-red/package.nix
index c857ea7ba97b..65ce2954ba7b 100644
--- a/pkgs/by-name/ma/marwaita-red/package.nix
+++ b/pkgs/by-name/ma/marwaita-red/package.nix
@@ -6,7 +6,7 @@
   gtk-engine-murrine,
   gtk_engines,
   librsvg,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Marwaita GTK theme with Peppermint Os Linux style";
diff --git a/pkgs/by-name/ma/marwaita-teal/package.nix b/pkgs/by-name/ma/marwaita-teal/package.nix
index b405d3cc87ea..32929e48f53e 100644
--- a/pkgs/by-name/ma/marwaita-teal/package.nix
+++ b/pkgs/by-name/ma/marwaita-teal/package.nix
@@ -6,7 +6,7 @@
   gtk-engine-murrine,
   gtk_engines,
   librsvg,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Manjaro Style of Marwaita GTK theme";
diff --git a/pkgs/by-name/ma/marwaita-yellow/package.nix b/pkgs/by-name/ma/marwaita-yellow/package.nix
index 2b1346214753..c9635a8d9084 100644
--- a/pkgs/by-name/ma/marwaita-yellow/package.nix
+++ b/pkgs/by-name/ma/marwaita-yellow/package.nix
@@ -6,7 +6,7 @@
   gtk-engine-murrine,
   gtk_engines,
   librsvg,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Marwaita GTK theme with Pop_os Linux style";
diff --git a/pkgs/by-name/ma/marwaita/package.nix b/pkgs/by-name/ma/marwaita/package.nix
index 6698fe3a9362..43fcdf65e965 100644
--- a/pkgs/by-name/ma/marwaita/package.nix
+++ b/pkgs/by-name/ma/marwaita/package.nix
@@ -6,7 +6,7 @@
   gtk-engine-murrine,
   gtk_engines,
   librsvg,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -39,7 +39,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "GTK theme supporting Budgie, Pantheon, Mate, Xfce4 and GNOME desktops";
diff --git a/pkgs/by-name/ma/matcha-gtk-theme/package.nix b/pkgs/by-name/ma/matcha-gtk-theme/package.nix
index 74d5dde06f25..c8daeedec121 100644
--- a/pkgs/by-name/ma/matcha-gtk-theme/package.nix
+++ b/pkgs/by-name/ma/matcha-gtk-theme/package.nix
@@ -6,7 +6,7 @@
   gtk-engine-murrine,
   jdupes,
   librsvg,
-  gitUpdater,
+  nix-update-script,
   colorVariants ? [ ], # default: all
   themeVariants ? [ ], # default: blue
 }:
@@ -68,7 +68,7 @@ lib.checkListOfEnum "${pname}: color variants" [ "standard" "light" "dark" ] col
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Stylish flat Design theme for GTK based desktop environments";
diff --git a/pkgs/by-name/mi/mission-planner/package.nix b/pkgs/by-name/mi/mission-planner/package.nix
index 626f499f9e15..f6e7a0f3b0d9 100644
--- a/pkgs/by-name/mi/mission-planner/package.nix
+++ b/pkgs/by-name/mi/mission-planner/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   unzip,
   mono,
-  gitUpdater,
+  nix-update-script,
 }:
 
 let
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "ArduPilot ground station";
diff --git a/pkgs/by-name/mk/mkcal/package.nix b/pkgs/by-name/mk/mkcal/package.nix
index bb2bae2d0d00..c4fb523f0d50 100644
--- a/pkgs/by-name/mk/mkcal/package.nix
+++ b/pkgs/by-name/mk/mkcal/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   doxygen,
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests.pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       # version field doesn't exactly match current version
diff --git a/pkgs/by-name/mo/mojave-gtk-theme/package.nix b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
index 2f8c76af7f87..ca26f21e5ccb 100644
--- a/pkgs/by-name/mo/mojave-gtk-theme/package.nix
+++ b/pkgs/by-name/mo/mojave-gtk-theme/package.nix
@@ -17,7 +17,7 @@
   opacityVariants ? [ ], # default to all
   themeVariants ? [ ], # default to MacOS blue
   wallpapers ? false,
-  gitUpdater,
+  nix-update-script,
 }:
 
 let
@@ -164,7 +164,7 @@ lib.checkListOfEnum "${pname}: button size variants" [ "standard" "small" ] butt
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = {
       description = "Mac OSX Mojave like theme for GTK based desktop environments";
diff --git a/pkgs/by-name/mo/moodle-dl/package.nix b/pkgs/by-name/mo/moodle-dl/package.nix
index 61180f9c4e8b..1dc9a4fc7b04 100644
--- a/pkgs/by-name/mo/moodle-dl/package.nix
+++ b/pkgs/by-name/mo/moodle-dl/package.nix
@@ -1,4 +1,4 @@
-{ lib, python3Packages, fetchFromGitHub, gitUpdater }:
+{ lib, python3Packages, fetchFromGitHub, nix-update-script }:
 
 python3Packages.buildPythonApplication rec {
   pname = "moodle-dl";
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication rec {
   # upstream has no tests
   doCheck = false;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/C0D3D3V/Moodle-Downloader-2";
diff --git a/pkgs/by-name/ne/net-cpp/package.nix b/pkgs/by-name/ne/net-cpp/package.nix
index fedb695fc245..a520fc88a9c6 100644
--- a/pkgs/by-name/ne/net-cpp/package.nix
+++ b/pkgs/by-name/ne/net-cpp/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   # https://gitlab.com/ubports/development/core/lib-cpp/net-cpp/-/issues/5
   boost186,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/ni/nix-prefetch/package.nix b/pkgs/by-name/ni/nix-prefetch/package.nix
index 423b2df932ca..6060304bb79d 100644
--- a/pkgs/by-name/ni/nix-prefetch/package.nix
+++ b/pkgs/by-name/ni/nix-prefetch/package.nix
@@ -23,7 +23,7 @@
   nix,
 
   versionCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/nu/numix-gtk-theme/package.nix b/pkgs/by-name/nu/numix-gtk-theme/package.nix
index 9cd859e9906d..865e2ed8fbc3 100644
--- a/pkgs/by-name/nu/numix-gtk-theme/package.nix
+++ b/pkgs/by-name/nu/numix-gtk-theme/package.nix
@@ -7,7 +7,7 @@
   libxml2,
   gdk-pixbuf,
   gtk-engine-murrine,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     patchShebangs .
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Modern flat theme with a combination of light and dark elements (GNOME, Unity, Xfce and Openbox)";
diff --git a/pkgs/by-name/nu/numix-icon-theme-circle/package.nix b/pkgs/by-name/nu/numix-icon-theme-circle/package.nix
index 27254bdebf71..3888f373359a 100644
--- a/pkgs/by-name/nu/numix-icon-theme-circle/package.nix
+++ b/pkgs/by-name/nu/numix-icon-theme-circle/package.nix
@@ -5,7 +5,7 @@
   gtk3,
   numix-icon-theme,
   hicolor-icon-theme,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -45,7 +45,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Numix icon theme (circle version)";
diff --git a/pkgs/by-name/nu/numix-icon-theme-square/package.nix b/pkgs/by-name/nu/numix-icon-theme-square/package.nix
index d59d7a8f3755..e3a4a40b54f3 100644
--- a/pkgs/by-name/nu/numix-icon-theme-square/package.nix
+++ b/pkgs/by-name/nu/numix-icon-theme-square/package.nix
@@ -5,7 +5,7 @@
   gtk3,
   numix-icon-theme,
   hicolor-icon-theme,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -45,7 +45,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Numix icon theme (square version)";
diff --git a/pkgs/by-name/pc/pc/package.nix b/pkgs/by-name/pc/pc/package.nix
index 9abcda1d567b..c8857009cd94 100644
--- a/pkgs/by-name/pc/pc/package.nix
+++ b/pkgs/by-name/pc/pc/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   byacc,
   fetchFromSourcehut,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Programmer's calculator";
diff --git a/pkgs/by-name/pe/pegtl/package.nix b/pkgs/by-name/pe/pegtl/package.nix
index 28052ee7513b..fb8f797610c2 100644
--- a/pkgs/by-name/pe/pegtl/package.nix
+++ b/pkgs/by-name/pe/pegtl/package.nix
@@ -1,7 +1,7 @@
 {
   cmake,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   lib,
   ninja,
   stdenv,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/taocpp/pegtl";
diff --git a/pkgs/by-name/pe/persistent-cache-cpp/package.nix b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
index e1d7bb70efa4..29dce9ff610d 100644
--- a/pkgs/by-name/pe/persistent-cache-cpp/package.nix
+++ b/pkgs/by-name/pe/persistent-cache-cpp/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   boost,
   cmake,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/pf/pfetch/package.nix b/pkgs/by-name/pf/pfetch/package.nix
index b3cb60105396..651105c8d66c 100644
--- a/pkgs/by-name/pf/pfetch/package.nix
+++ b/pkgs/by-name/pf/pfetch/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   versionCheckHook,
 }:
 
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation rec {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ph/photini/package.nix b/pkgs/by-name/ph/photini/package.nix
index c9d8bd031bc4..37cd293fbfc0 100644
--- a/pkgs/by-name/ph/photini/package.nix
+++ b/pkgs/by-name/ph/photini/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  gitUpdater,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -35,7 +35,7 @@ python3Packages.buildPythonApplication rec {
     toml
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/jim-easterbrook/Photini";
diff --git a/pkgs/by-name/pi/picotool/package.nix b/pkgs/by-name/pi/picotool/package.nix
index 76460c9d24e5..8cf9d7382330 100644
--- a/pkgs/by-name/pi/picotool/package.nix
+++ b/pkgs/by-name/pi/picotool/package.nix
@@ -8,7 +8,7 @@
   pico-sdk,
   mbedtls_2,
   versionCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/pl/platform-folders/package.nix b/pkgs/by-name/pl/platform-folders/package.nix
index 5fa41c391595..bcd6a5de3863 100644
--- a/pkgs/by-name/pl/platform-folders/package.nix
+++ b/pkgs/by-name/pl/platform-folders/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=${if stdenv.hostPlatform.isStatic then "OFF" else "ON"}"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "C++ library to look for standard platform directories so that you do not need to write platform-specific code";
diff --git a/pkgs/by-name/pm/pmbootstrap/package.nix b/pkgs/by-name/pm/pmbootstrap/package.nix
index 7a9ed331c49c..2e3d40234c28 100644
--- a/pkgs/by-name/pm/pmbootstrap/package.nix
+++ b/pkgs/by-name/pm/pmbootstrap/package.nix
@@ -8,7 +8,7 @@
   fetchFromGitLab,
   sudo,
   python3Packages,
-  gitUpdater,
+  nix-update-script,
   util-linux,
   versionCheckHook,
 }:
@@ -69,7 +69,7 @@ python3Packages.buildPythonApplication rec {
     }"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Sophisticated chroot/build/flash tool to develop and install postmarketOS";
diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
index eb9638e74ab1..1366cbf76388 100644
--- a/pkgs/by-name/pr/process-cpp/package.nix
+++ b/pkgs/by-name/pr/process-cpp/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   testers,
-  gitUpdater,
+  nix-update-script,
   cmake,
   coreutils,
   boost,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/pr/properties-cpp/package.nix b/pkgs/by-name/pr/properties-cpp/package.nix
index 887c1e2eeec9..1d75d1976e04 100644
--- a/pkgs/by-name/pr/properties-cpp/package.nix
+++ b/pkgs/by-name/pr/properties-cpp/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   pkg-config,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/qo/qogir-icon-theme/package.nix b/pkgs/by-name/qo/qogir-icon-theme/package.nix
index 26b7c6e39bdc..c599f33b4642 100644
--- a/pkgs/by-name/qo/qogir-icon-theme/package.nix
+++ b/pkgs/by-name/qo/qogir-icon-theme/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gtk3,
   hicolor-icon-theme,
   jdupes,
@@ -64,7 +64,7 @@ lib.checkListOfEnum "${pname}: color variants" [ "standard" "dark" "all" ] color
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Flat colorful design icon theme";
diff --git a/pkgs/by-name/qo/qogir-theme/package.nix b/pkgs/by-name/qo/qogir-theme/package.nix
index 622c7cdf85ae..a805fad1bda7 100644
--- a/pkgs/by-name/qo/qogir-theme/package.nix
+++ b/pkgs/by-name/qo/qogir-theme/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gdk-pixbuf,
   gnome-themes-extra,
   gtk-engine-murrine,
@@ -82,7 +82,7 @@ lib.checkListOfEnum "${pname}: theme variants" [ "default" "manjaro" "ubuntu" "a
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Flat Design theme for GTK based desktop environments";
diff --git a/pkgs/by-name/r1/r128gain/package.nix b/pkgs/by-name/r1/r128gain/package.nix
index 63b7d312d5bd..6276c19c8625 100644
--- a/pkgs/by-name/r1/r128gain/package.nix
+++ b/pkgs/by-name/r1/r128gain/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   replaceVars,
   ffmpeg,
   python3Packages,
@@ -40,7 +40,7 @@ python3Packages.buildPythonApplication rec {
   # sandbox to be disabled.
   doCheck = false;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Fast audio loudness scanner & tagger (ReplayGain v2 / R128)";
diff --git a/pkgs/by-name/re/reversal-icon-theme/package.nix b/pkgs/by-name/re/reversal-icon-theme/package.nix
index c7e445851e60..6742d1bbb75e 100644
--- a/pkgs/by-name/re/reversal-icon-theme/package.nix
+++ b/pkgs/by-name/re/reversal-icon-theme/package.nix
@@ -7,7 +7,7 @@
   adwaita-icon-theme,
   hicolor-icon-theme,
   numix-icon-theme-circle,
-  gitUpdater,
+  nix-update-script,
   allColorVariants ? false,
   colorVariants ? [ ],
 }:
@@ -83,7 +83,7 @@ lib.checkListOfEnum "${pname}: color variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Colorful Design Rectangle icon theme";
diff --git a/pkgs/by-name/re/revup/package.nix b/pkgs/by-name/re/revup/package.nix
index fe47f2c58437..fd3aedbc148b 100644
--- a/pkgs/by-name/re/revup/package.nix
+++ b/pkgs/by-name/re/revup/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchPypi,
-  gitUpdater,
+  nix-update-script,
   python3Packages,
   testers,
 }:
@@ -40,7 +40,7 @@ let
     ];
 
     passthru = {
-      updateScript = gitUpdater { };
+      updateScript = nix-update-script { };
       tests.version = testers.testVersion {
         package = self;
       };
diff --git a/pkgs/by-name/rp/rpiboot/package.nix b/pkgs/by-name/rp/rpiboot/package.nix
index a66c255ee5b5..a9df63590df2 100644
--- a/pkgs/by-name/rp/rpiboot/package.nix
+++ b/pkgs/by-name/rp/rpiboot/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   libusb1,
   pkg-config,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     cp -r msd firmware eeprom-erase mass-storage-gadget* recovery* secure-boot* rpi-imager-embedded $out/share/rpiboot
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/raspberrypi/usbboot";
diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
index bfa968d43e2e..67dfa9fac8fb 100644
--- a/pkgs/by-name/rt/rtabmap/package.nix
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -28,7 +28,7 @@
   hidapi,
 
   # passthru
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [ "-Wno-dev" ];
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/ru/runelite/package.nix b/pkgs/by-name/ru/runelite/package.nix
index 158cc94fb9ce..c858dd473ca6 100644
--- a/pkgs/by-name/ru/runelite/package.nix
+++ b/pkgs/by-name/ru/runelite/package.nix
@@ -7,7 +7,7 @@
   jdk17,
   jre,
   xorg,
-  gitUpdater,
+  nix-update-script,
   libGL,
 }:
 
@@ -59,7 +59,7 @@ maven.buildMavenPackage rec {
       --add-flags "-jar $out/share/RuneLite.jar"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Open source Old School RuneScape client";
diff --git a/pkgs/by-name/sa/sailfish-access-control/package.nix b/pkgs/by-name/sa/sailfish-access-control/package.nix
index 305dc0bbd96b..598258f7e5ef 100644
--- a/pkgs/by-name/sa/sailfish-access-control/package.nix
+++ b/pkgs/by-name/sa/sailfish-access-control/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   testers,
   glib,
   libsForQt5,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests = {
       pkg-config = testers.hasPkgConfigModules {
         package = finalAttrs.finalPackage;
diff --git a/pkgs/by-name/sa/sanjuuni/package.nix b/pkgs/by-name/sa/sanjuuni/package.nix
index 71d96226cf07..d2132581ad8f 100644
--- a/pkgs/by-name/sa/sanjuuni/package.nix
+++ b/pkgs/by-name/sa/sanjuuni/package.nix
@@ -7,7 +7,7 @@
   poco,
   ocl-icd,
   opencl-clhpp,
-  gitUpdater,
+  nix-update-script,
   callPackage,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     tests = {
       run-on-nixos-artwork = callPackage ./tests/run-on-nixos-artwork.nix { };
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/by-name/se/serpl/package.nix b/pkgs/by-name/se/serpl/package.nix
index 7603bc865374..5917837e22b0 100644
--- a/pkgs/by-name/se/serpl/package.nix
+++ b/pkgs/by-name/se/serpl/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   makeWrapper,
   ripgrep,
 }:
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage {
       --prefix PATH : "${lib.strings.makeBinPath [ ripgrep ]}"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Simple terminal UI for search and replace, ala VS Code";
diff --git a/pkgs/by-name/sm/smap/package.nix b/pkgs/by-name/sm/smap/package.nix
index bad8a00ece3a..60277e79b31a 100644
--- a/pkgs/by-name/sm/smap/package.nix
+++ b/pkgs/by-name/sm/smap/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -25,7 +25,7 @@ buildGoModule rec {
     "-w"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Drop-in replacement for Nmap powered by shodan.io";
diff --git a/pkgs/by-name/so/sov/package.nix b/pkgs/by-name/so/sov/package.nix
index 747c39e7cadb..88d2809bfea1 100644
--- a/pkgs/by-name/so/sov/package.nix
+++ b/pkgs/by-name/so/sov/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   fetchpatch2,
   freetype,
-  gitUpdater,
+  nix-update-script,
   libglvnd,
   libxkbcommon,
   meson,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/milgra/sov";
diff --git a/pkgs/by-name/sw/sweet-nova/package.nix b/pkgs/by-name/sw/sweet-nova/package.nix
index 6b99c8769c3b..eb28ed91a3b4 100644
--- a/pkgs/by-name/sw/sweet-nova/package.nix
+++ b/pkgs/by-name/sw/sweet-nova/package.nix
@@ -1,6 +1,6 @@
 {
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   lib,
   stdenvNoCC,
 }:
@@ -40,7 +40,7 @@ stdenvNoCC.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Dark and colorful, blurry theme for the KDE Plasma desktop";
diff --git a/pkgs/by-name/ub/ubports-click/package.nix b/pkgs/by-name/ub/ubports-click/package.nix
index c6597596e206..d58ee3a6d80f 100644
--- a/pkgs/by-name/ub/ubports-click/package.nix
+++ b/pkgs/by-name/ub/ubports-click/package.nix
@@ -1,7 +1,7 @@
 {
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   lib,
   stdenv,
   testers,
@@ -146,7 +146,7 @@ let
     '';
 
     passthru = {
-      updateScript = gitUpdater { };
+      updateScript = nix-update-script { };
     };
 
     meta = {
diff --git a/pkgs/by-name/un/unblob/package.nix b/pkgs/by-name/un/unblob/package.nix
index 0dc24850b9ae..fb33c8ca8255 100644
--- a/pkgs/by-name/un/unblob/package.nix
+++ b/pkgs/by-name/un/unblob/package.nix
@@ -3,7 +3,7 @@
   fetchpatch,
   python3,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   makeWrapper,
   e2fsprogs,
   jefferson,
@@ -113,7 +113,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     # helpful to easily add these to a nix-shell environment
     inherit runtimeDeps;
   };
diff --git a/pkgs/by-name/un/unbook/package.nix b/pkgs/by-name/un/unbook/package.nix
index 0a80554a9180..99ce443e6b6d 100644
--- a/pkgs/by-name/un/unbook/package.nix
+++ b/pkgs/by-name/un/unbook/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   calibre,
-  gitUpdater,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
     wrapProgram $out/bin/unbook --prefix PATH : ${lib.makeBinPath [ calibre ]}
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Ebook to self-contained-HTML converter";
diff --git a/pkgs/by-name/up/upscaler/package.nix b/pkgs/by-name/up/upscaler/package.nix
index 8fc336d9b205..284d936fe117 100644
--- a/pkgs/by-name/up/upscaler/package.nix
+++ b/pkgs/by-name/up/upscaler/package.nix
@@ -5,7 +5,7 @@
   gtk4,
   meson,
   ninja,
-  gitUpdater,
+  nix-update-script,
   desktop-file-utils,
   appstream,
   blueprint-compiler,
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-WjhefFyd1hnngD/uIvgjAI4i6AyoldDJKWocvotGw9g=";
   };
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   postPatch = ''
     substituteInPlace upscaler/window.py \
diff --git a/pkgs/by-name/vi/vimix-gtk-themes/package.nix b/pkgs/by-name/vi/vimix-gtk-themes/package.nix
index 30da5f31cb41..5c92c1ae3453 100644
--- a/pkgs/by-name/vi/vimix-gtk-themes/package.nix
+++ b/pkgs/by-name/vi/vimix-gtk-themes/package.nix
@@ -7,7 +7,7 @@
   gtk_engines,
   jdupes,
   sassc,
-  gitUpdater,
+  nix-update-script,
   themeVariants ? [ ], # default: doder (blue)
   colorVariants ? [ ], # default: all
   sizeVariants ? [ ], # default: standard
@@ -86,7 +86,7 @@ lib.checkListOfEnum "${pname}: theme variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Flat Material Design theme for GTK based desktop environments";
diff --git a/pkgs/by-name/vi/vimix-icon-theme/package.nix b/pkgs/by-name/vi/vimix-icon-theme/package.nix
index eefc7aed915a..1ecf18e58921 100644
--- a/pkgs/by-name/vi/vimix-icon-theme/package.nix
+++ b/pkgs/by-name/vi/vimix-icon-theme/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gtk3,
   hicolor-icon-theme,
   jdupes,
@@ -70,7 +70,7 @@ lib.checkListOfEnum "${pname}: color variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Material Design icon theme based on Paper icon theme";
diff --git a/pkgs/by-name/wa/waycorner/package.nix b/pkgs/by-name/wa/waycorner/package.nix
index 5fa7c04d19f1..31987ddaa309 100644
--- a/pkgs/by-name/wa/waycorner/package.nix
+++ b/pkgs/by-name/wa/waycorner/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   fetchFromGitHub,
   wayland,
-  gitUpdater,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "waycorner";
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage rec {
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ wayland ]}
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Hot corners for Wayland";
diff --git a/pkgs/by-name/wh/whitesur-gtk-theme/package.nix b/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
index a79e58a143c5..523bf5101dbb 100644
--- a/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
+++ b/pkgs/by-name/wh/whitesur-gtk-theme/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   dialog,
   glib,
   gnome-themes-extra,
@@ -154,7 +154,7 @@ lib.checkListOfEnum "${pname}: window control buttons variants" [ "normal" "alt"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = {
       description = "MacOS BigSur like Gtk+ theme based on Elegant Design";
diff --git a/pkgs/by-name/wl/wl-kbptr/package.nix b/pkgs/by-name/wl/wl-kbptr/package.nix
index 10c1719b1c3e..a4e927a218a9 100644
--- a/pkgs/by-name/wl/wl-kbptr/package.nix
+++ b/pkgs/by-name/wl/wl-kbptr/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gtk3,
   libxkbcommon,
   meson,
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
   strictDeps = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/wl/wlogout/package.nix b/pkgs/by-name/wl/wlogout/package.nix
index 6a50af56cd81..2e68df19c8e5 100644
--- a/pkgs/by-name/wl/wlogout/package.nix
+++ b/pkgs/by-name/wl/wlogout/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   gtk-layer-shell,
   gtk3,
   libxkbcommon,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/by-name/xd/xdgmenumaker/package.nix b/pkgs/by-name/xd/xdgmenumaker/package.nix
index c4aee53b34d2..67fdd6fe4002 100644
--- a/pkgs/by-name/xd/xdgmenumaker/package.nix
+++ b/pkgs/by-name/xd/xdgmenumaker/package.nix
@@ -8,7 +8,7 @@
   python3Packages,
   txt2tags,
   wrapGAppsHook3,
-  gitUpdater,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -53,7 +53,7 @@ python3Packages.buildPythonApplication rec {
     makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Command line tool that generates XDG menus for several window managers";
diff --git a/pkgs/by-name/xs/xsct/package.nix b/pkgs/by-name/xs/xsct/package.nix
index 87ca5f91e987..58b88b5ecaf1 100644
--- a/pkgs/by-name/xs/xsct/package.nix
+++ b/pkgs/by-name/xs/xsct/package.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   libX11,
   libXrandr,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     "PREFIX=${placeholder "out"}"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Set color temperature of screen";
diff --git a/pkgs/by-name/zc/zchunk/package.nix b/pkgs/by-name/zc/zchunk/package.nix
index 6f1c049e29be..256db0388924 100644
--- a/pkgs/by-name/zc/zchunk/package.nix
+++ b/pkgs/by-name/zc/zchunk/package.nix
@@ -4,7 +4,7 @@
   callPackage,
   curl,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   meson,
   ninja,
   pkg-config,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests = lib.packagesFromDirectoryRecursive {
       inherit callPackage;
       directory = ./tests;
diff --git a/pkgs/by-name/zs/zsh-you-should-use/package.nix b/pkgs/by-name/zs/zsh-you-should-use/package.nix
index 03c184edaca3..41186bbae0ef 100644
--- a/pkgs/by-name/zs/zsh-you-should-use/package.nix
+++ b/pkgs/by-name/zs/zsh-you-should-use/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenvNoCC, ncurses, fetchFromGitHub, gitUpdater }:
+{ lib, stdenvNoCC, ncurses, fetchFromGitHub, nix-update-script }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "zsh-you-should-use";
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -D you-should-use.plugin.zsh $out/share/zsh/plugins/you-should-use/you-should-use.plugin.zsh
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/MichaelAquilina/zsh-you-should-use";
diff --git a/pkgs/data/icons/numix-icon-theme/default.nix b/pkgs/data/icons/numix-icon-theme/default.nix
index b14400ed0d61..2565331b6a6c 100644
--- a/pkgs/data/icons/numix-icon-theme/default.nix
+++ b/pkgs/data/icons/numix-icon-theme/default.nix
@@ -7,7 +7,7 @@
   breeze-icons,
   gnome-icon-theme,
   hicolor-icon-theme,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -49,7 +49,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Numix icon theme";
diff --git a/pkgs/data/icons/papirus-icon-theme/default.nix b/pkgs/data/icons/papirus-icon-theme/default.nix
index 8aa000b133fe..2072fdad8a81 100644
--- a/pkgs/data/icons/papirus-icon-theme/default.nix
+++ b/pkgs/data/icons/papirus-icon-theme/default.nix
@@ -9,7 +9,7 @@
   papirus-folders,
   color ? null,
   withElementary ? false,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -55,7 +55,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Pixel perfect icon theme for Linux";
diff --git a/pkgs/data/icons/tela-circle-icon-theme/default.nix b/pkgs/data/icons/tela-circle-icon-theme/default.nix
index e9226c205d0a..7e7db7cb7345 100644
--- a/pkgs/data/icons/tela-circle-icon-theme/default.nix
+++ b/pkgs/data/icons/tela-circle-icon-theme/default.nix
@@ -7,7 +7,7 @@
   gtk3,
   hicolor-icon-theme,
   jdupes,
-  gitUpdater,
+  nix-update-script,
   allColorVariants ? false,
   circularFolder ? false,
   colorVariants ? [ ], # default is standard
@@ -82,7 +82,7 @@ lib.checkListOfEnum "${pname}: color variants"
       runHook postInstall
     '';
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Flat and colorful personality icon theme";
diff --git a/pkgs/data/icons/zafiro-icons/default.nix b/pkgs/data/icons/zafiro-icons/default.nix
index 44858afeb9e3..86158dfdacab 100644
--- a/pkgs/data/icons/zafiro-icons/default.nix
+++ b/pkgs/data/icons/zafiro-icons/default.nix
@@ -9,7 +9,7 @@
   numix-icon-theme-circle,
   hicolor-icon-theme,
   jdupes,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -65,7 +65,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Icon pack flat with light colors";
diff --git a/pkgs/data/themes/colloid-kde/default.nix b/pkgs/data/themes/colloid-kde/default.nix
index ef620f4e3270..7217cc1ab69c 100644
--- a/pkgs/data/themes/colloid-kde/default.nix
+++ b/pkgs/data/themes/colloid-kde/default.nix
@@ -5,7 +5,7 @@
   kdeclarative,
   plasma-framework,
   plasma-workspace,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -65,7 +65,7 @@ stdenvNoCC.mkDerivation rec {
       >> $sddm/nix-support/propagated-user-env-packages
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Clean and concise theme for KDE Plasma desktop";
diff --git a/pkgs/data/themes/graphite-kde-theme/default.nix b/pkgs/data/themes/graphite-kde-theme/default.nix
index 7d1d548f9031..22c47a728ced 100644
--- a/pkgs/data/themes/graphite-kde-theme/default.nix
+++ b/pkgs/data/themes/graphite-kde-theme/default.nix
@@ -5,7 +5,7 @@
   kdeclarative,
   plasma-framework,
   plasma-workspace,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Flat Design theme for KDE Plasma desktop";
diff --git a/pkgs/data/themes/layan-kde/default.nix b/pkgs/data/themes/layan-kde/default.nix
index 2f08b5ccdcaa..b2d0c6e47ccb 100644
--- a/pkgs/data/themes/layan-kde/default.nix
+++ b/pkgs/data/themes/layan-kde/default.nix
@@ -5,7 +5,7 @@
   kdeclarative,
   plasma-framework,
   plasma-workspace,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Flat Design theme for KDE Plasma desktop";
diff --git a/pkgs/data/themes/whitesur-kde/default.nix b/pkgs/data/themes/whitesur-kde/default.nix
index 3c42179c86a0..8b81a101ba01 100644
--- a/pkgs/data/themes/whitesur-kde/default.nix
+++ b/pkgs/data/themes/whitesur-kde/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
 }:
 
 # NOTE:
@@ -66,7 +66,7 @@ stdenvNoCC.mkDerivation rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "MacOS big sur like theme for KDE Plasma desktop";
diff --git a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
index cb63a2cb8ac3..0584fe3aeb60 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-mediaplayer-app/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   cmake,
   gettext,
@@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.vm = nixosTests.lomiri-mediaplayer-app;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
index 515561bb8bb1..8fd749137fa7 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   accountsservice,
   ayatana-indicator-datetime,
@@ -190,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/applications/lomiri/default.nix b/pkgs/desktops/lomiri/applications/lomiri/default.nix
index 31366ae745c1..7da19b58d347 100644
--- a/pkgs/desktops/lomiri/applications/lomiri/default.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitLab,
   fetchpatch,
   fetchpatch2,
-  gitUpdater,
+  nix-update-script,
   linkFarm,
   replaceVars,
   nixosTests,
@@ -274,7 +274,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru = {
     etcLayoutsFile = "lomiri/keymaps";
     tests = nixosTests.lomiri;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     greeter = linkFarm "lomiri-greeter" [
       {
         path = "${finalAttrs.finalPackage}/share/lightdm/greeters/lomiri-greeter.desktop";
diff --git a/pkgs/desktops/lomiri/applications/morph-browser/default.nix b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
index 9e273d032ce1..250c002cc5f5 100644
--- a/pkgs/desktops/lomiri/applications/morph-browser/default.nix
+++ b/pkgs/desktops/lomiri/applications/morph-browser/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   cmake,
   gettext,
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests = {
       # Test of morph-browser itself
       standalone = nixosTests.morph-browser;
diff --git a/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix b/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
index dcbc3b3233da..3df81fe0ce93 100644
--- a/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-schemas/default.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   cmake-extras,
@@ -45,7 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/data/lomiri-session/default.nix b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
index fdc7b90ad875..9d62af0d503b 100644
--- a/pkgs/desktops/lomiri/data/lomiri-session/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-session/default.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   bash,
   cmake,
@@ -80,7 +80,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       # "lomiri-touch"
     ];
     tests.lomiri = nixosTests.lomiri;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix b/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
index e940bb1c03e6..56237586e40e 100644
--- a/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-sounds/default.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
 }:
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix b/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
index b45868c2808b..c6190225d687 100644
--- a/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -35,7 +35,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Wallpapers for the Lomiri Operating Environment, gathered from people of the Ubuntu Touch / UBports community";
diff --git a/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix b/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix
index 91be03cd1df8..fdecfbf02326 100644
--- a/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix
+++ b/pkgs/desktops/lomiri/data/suru-icon-theme/default.nix
@@ -2,7 +2,7 @@
   stdenvNoCC,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   gtk3,
   hicolor-icon-theme,
   ubuntu-themes,
@@ -44,7 +44,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontDropIconThemeCache = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Suru Icon Theme for Lomiri Operating Environment";
diff --git a/pkgs/desktops/lomiri/development/deviceinfo/default.nix b/pkgs/desktops/lomiri/development/deviceinfo/default.nix
index 0ceae216c9dd..c9c7966468a6 100644
--- a/pkgs/desktops/lomiri/development/deviceinfo/default.nix
+++ b/pkgs/desktops/lomiri/development/deviceinfo/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   pkg-config,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
index d2fff65bf5f8..0f17c3f4a737 100644
--- a/pkgs/desktops/lomiri/development/geonames/default.nix
+++ b/pkgs/desktops/lomiri/development/geonames/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   buildPackages,
   cmake,
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/development/gmenuharness/default.nix b/pkgs/desktops/lomiri/development/gmenuharness/default.nix
index e9b4cca04120..5f19ef24d13e 100644
--- a/pkgs/desktops/lomiri/development/gmenuharness/default.nix
+++ b/pkgs/desktops/lomiri/development/gmenuharness/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   cmake-extras,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/development/libusermetrics/default.nix b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
index 7305db4cb593..6d4ef0677e0d 100644
--- a/pkgs/desktops/lomiri/development/libusermetrics/default.nix
+++ b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   cmake-extras,
@@ -114,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/development/lomiri-api/default.nix b/pkgs/desktops/lomiri/development/lomiri-api/default.nix
index 8786b0928d72..ddfd572f8afd 100644
--- a/pkgs/desktops/lomiri/development/lomiri-api/default.nix
+++ b/pkgs/desktops/lomiri/development/lomiri-api/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   makeFontsConf,
   testers,
   cmake,
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
index b4080874ee96..fc8c4012090f 100644
--- a/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
+++ b/pkgs/desktops/lomiri/development/lomiri-app-launch/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   cmake-extras,
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/development/trust-store/default.nix b/pkgs/desktops/lomiri/development/trust-store/default.nix
index dacb1ceedac2..fddec53b3560 100644
--- a/pkgs/desktops/lomiri/development/trust-store/default.nix
+++ b/pkgs/desktops/lomiri/development/trust-store/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   # dbus-cpp not compatible with Boost 1.87
   # https://gitlab.com/ubports/development/core/lib-cpp/dbus-cpp/-/issues/8
@@ -132,7 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/development/u1db-qt/default.nix b/pkgs/desktops/lomiri/development/u1db-qt/default.nix
index 9e8d6b20f295..95c982a71362 100644
--- a/pkgs/desktops/lomiri/development/u1db-qt/default.nix
+++ b/pkgs/desktops/lomiri/development/u1db-qt/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   dbus-test-runner,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/qml/lomiri-action-api/default.nix b/pkgs/desktops/lomiri/qml/lomiri-action-api/default.nix
index 8493e89f8f15..9e17c500a2cc 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-action-api/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-action-api/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   dbus,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix b/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix
index 61bf4d6db240..6a76f633f4f5 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-notifications/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   cmake,
   dbus,
   libqtdbustest,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     export QT_PLUGIN_PATH=${lib.getBin qtbase}/${qtbase.qtPluginPrefix}
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Free Desktop Notification server QML implementation for Lomiri";
diff --git a/pkgs/desktops/lomiri/qml/lomiri-settings-components/default.nix b/pkgs/desktops/lomiri/qml/lomiri-settings-components/default.nix
index 0ce25119ef6a..44c079c40b88 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-settings-components/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-settings-components/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   cmake,
   cmake-extras,
   pkg-config,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "QML settings components for the Lomiri Desktop Environment";
diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix
index 800163372b0a..2da6bbd5469d 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-extras/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   cmake,
   cmake-extras,
   cups,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
index 3ad337e3dd80..f9b25c95cc02 100644
--- a/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
+++ b/pkgs/desktops/lomiri/qml/lomiri-ui-toolkit/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   substituteAll,
   testers,
   dbus-test-runner,
@@ -218,7 +218,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
index 967485fcf403..483a651b1721 100644
--- a/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
+++ b/pkgs/desktops/lomiri/qml/qqc2-suru-style/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   qmake,
   qtdeclarative,
   qtquickcontrols2,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Suru Style for QtQuick Controls 2";
diff --git a/pkgs/desktops/lomiri/services/biometryd/default.nix b/pkgs/desktops/lomiri/services/biometryd/default.nix
index 0636f116e452..d562bea2a890 100644
--- a/pkgs/desktops/lomiri/services/biometryd/default.nix
+++ b/pkgs/desktops/lomiri/services/biometryd/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   # https://gitlab.com/ubports/development/core/biometryd/-/issues/8
   boost186,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/desktops/lomiri/services/hfd-service/default.nix b/pkgs/desktops/lomiri/services/hfd-service/default.nix
index 9df11be34d6d..c0e14894209a 100644
--- a/pkgs/desktops/lomiri/services/hfd-service/default.nix
+++ b/pkgs/desktops/lomiri/services/hfd-service/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   accountsservice,
   cmake,
   cmake-extras,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "DBus-activated service that manages human feedback devices such as LEDs and vibrators on mobile devices";
diff --git a/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix b/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
index 753dc120f3cf..91d46c73212b 100644
--- a/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-content-hub/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   cmake-extras,
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
index 4bd5ad3c4342..98b510e62a13 100644
--- a/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-download-manager/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   boost,
   cmake,
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix b/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
index f4f793cf577e..7344a00ebad4 100644
--- a/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-history-service/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   dbus,
@@ -147,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
index 5ae4396f939d..3ac412126c87 100644
--- a/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-indicator-network/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   testers,
   cmake,
@@ -128,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       vm = nixosTests.ayatana-indicators;
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
index 710792e3a813..cdbc431fcf04 100644
--- a/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-polkit-agent/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   cmake,
   cmake-extras,
   dbus,
@@ -92,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Parallelism breaks dbus during tests
   enableParallelChecking = false;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Policy kit agent for the Lomiri desktop";
diff --git a/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix b/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
index d89e51c193bc..858888114cb1 100644
--- a/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-telephony-service/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   runCommand,
   ayatana-indicator-messages,
@@ -207,7 +207,7 @@ stdenv.mkDerivation (finalAttrs: {
       lomiri-indicator-telephony-service = [ "lomiri" ];
     };
     tests.vm = nixosTests.ayatana-indicators;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
index a9cb0b7da1d9..aa01b35a4560 100644
--- a/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-thumbnailer/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitLab,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   testers,
   boost,
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
index f94b6f971f8b..080b3a821767 100644
--- a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
+++ b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   cmake-extras,
@@ -163,7 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lomiri/services/mediascanner2/default.nix b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
index 86172e2774c6..8ff57556edd6 100644
--- a/pkgs/desktops/lomiri/services/mediascanner2/default.nix
+++ b/pkgs/desktops/lomiri/services/mediascanner2/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitLab,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
   testers,
   # dbus-cpp not compatible with Boost 1.87
@@ -117,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/desktops/lxde/core/lxtask/default.nix b/pkgs/desktops/lxde/core/lxtask/default.nix
index c72f5ec607f9..6db4c3e50ee1 100644
--- a/pkgs/desktops/lxde/core/lxtask/default.nix
+++ b/pkgs/desktops/lxde/core/lxtask/default.nix
@@ -7,7 +7,7 @@
   intltool,
   libintl,
   pkg-config,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--enable-gtk3" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://lxde.sourceforge.net/";
diff --git a/pkgs/desktops/lxqt/compton-conf/default.nix b/pkgs/desktops/lxqt/compton-conf/default.nix
index 3db308a08c7c..1654a2b5e276 100644
--- a/pkgs/desktops/lxqt/compton-conf/default.nix
+++ b/pkgs/desktops/lxqt/compton-conf/default.nix
@@ -10,7 +10,7 @@
   qttools,
   qtx11extras,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
       --replace-fail "DESTINATION \"\''${LXQT_ETC_XDG_DIR}" "DESTINATION \"etc/xdg" \
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix b/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
index 3c71e8d3268d..78e66f9abfa2 100644
--- a/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
+++ b/pkgs/desktops/lxqt/libdbusmenu-lxqt/default.nix
@@ -5,7 +5,7 @@
   cmake,
   qtbase,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index 734818687e4d..d9f67fd8772b 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -15,7 +15,7 @@
   pkg-config,
   qttools,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
   version ? "2.1.0",
   qtx11extras ? null,
 }:
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     pcre
   ] ++ (lib.optionals (lib.versionAtLeast "2.0.0" version) [ qtx11extras ]);
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/libfm-qt";
diff --git a/pkgs/desktops/lxqt/liblxqt/default.nix b/pkgs/desktops/lxqt/liblxqt/default.nix
index 2e884006e2a7..039905bd7dcb 100644
--- a/pkgs/desktops/lxqt/liblxqt/default.nix
+++ b/pkgs/desktops/lxqt/liblxqt/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  gitUpdater,
+  nix-update-script,
   kwindowsystem,
   libXScrnSaver,
   libqtxdg,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     sed -i "s|\''${POLKITQT-1_POLICY_FILES_INSTALL_DIR}|''${out}/share/polkit-1/actions|" CMakeLists.txt
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Core utility library for all LXQt components";
diff --git a/pkgs/desktops/lxqt/libqtxdg/default.nix b/pkgs/desktops/lxqt/libqtxdg/default.nix
index 89ae2a931865..7ae9adf2390f 100644
--- a/pkgs/desktops/lxqt/libqtxdg/default.nix
+++ b/pkgs/desktops/lxqt/libqtxdg/default.nix
@@ -7,7 +7,7 @@
   qtsvg,
   lxqt-build-tools,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
   version ? "4.1.0",
 }:
 
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     )
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/libqtxdg";
diff --git a/pkgs/desktops/lxqt/libsysstat/default.nix b/pkgs/desktops/lxqt/libsysstat/default.nix
index 2030d5579e32..91724d8e9d6d 100644
--- a/pkgs/desktops/lxqt/libsysstat/default.nix
+++ b/pkgs/desktops/lxqt/libsysstat/default.nix
@@ -6,7 +6,7 @@
   qtbase,
   lxqt-build-tools,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/desktops/lxqt/lximage-qt/default.nix b/pkgs/desktops/lxqt/lximage-qt/default.nix
index 9beecc88fe05..26e341584a9a 100644
--- a/pkgs/desktops/lxqt/lximage-qt/default.nix
+++ b/pkgs/desktops/lxqt/lximage-qt/default.nix
@@ -16,7 +16,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lximage-qt";
diff --git a/pkgs/desktops/lxqt/lxqt-about/default.nix b/pkgs/desktops/lxqt/lxqt-about/default.nix
index 08103ae0f946..ac6b5272b362 100644
--- a/pkgs/desktops/lxqt/lxqt-about/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-about/default.nix
@@ -11,7 +11,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-about";
diff --git a/pkgs/desktops/lxqt/lxqt-admin/default.nix b/pkgs/desktops/lxqt/lxqt-admin/default.nix
index 12fca14d95bf..accde8ade1b6 100644
--- a/pkgs/desktops/lxqt/lxqt-admin/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-admin/default.nix
@@ -12,7 +12,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-admin";
diff --git a/pkgs/desktops/lxqt/lxqt-archiver/default.nix b/pkgs/desktops/lxqt/lxqt-archiver/default.nix
index 144c819a177e..121d90415bf3 100644
--- a/pkgs/desktops/lxqt/lxqt-archiver/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-archiver/default.nix
@@ -13,7 +13,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-archiver/";
diff --git a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
index 15c2a73c9f0f..46b78131903c 100644
--- a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
@@ -9,7 +9,7 @@
   glib,
   perl,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
   version ? "2.1.0",
 }:
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     cp ${./LXQtConfigVars.cmake} $out/share/cmake/lxqt${lib.optionalString (lib.versionAtLeast version "2.0.0") "2"}-build-tools/modules/LXQtConfigVars.cmake
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-build-tools";
diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index 6977648d4e06..426fdab4394b 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -23,7 +23,7 @@
   wrapQtAppsHook,
   xf86inputlibinput,
   xkeyboard_config,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
                 '${xkeyboard_config}/share/X11/xkb/rules/base.lst'
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-config";
diff --git a/pkgs/desktops/lxqt/lxqt-globalkeys/default.nix b/pkgs/desktops/lxqt/lxqt-globalkeys/default.nix
index 4e2cb1a8c705..ce9ee029c02b 100644
--- a/pkgs/desktops/lxqt/lxqt-globalkeys/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-globalkeys/default.nix
@@ -11,7 +11,7 @@
   liblxqt,
   libqtxdg,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libqtxdg
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-globalkeys";
diff --git a/pkgs/desktops/lxqt/lxqt-menu-data/default.nix b/pkgs/desktops/lxqt/lxqt-menu-data/default.nix
index ccb89df6fd59..f8f71cd1808c 100644
--- a/pkgs/desktops/lxqt/lxqt-menu-data/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-menu-data/default.nix
@@ -6,7 +6,7 @@
   lxqt-build-tools,
   qttools,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     wrapQtAppsHook
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-menu-data";
diff --git a/pkgs/desktops/lxqt/lxqt-notificationd/default.nix b/pkgs/desktops/lxqt/lxqt-notificationd/default.nix
index df05f4664e66..e0fde3c29518 100644
--- a/pkgs/desktops/lxqt/lxqt-notificationd/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-notificationd/default.nix
@@ -13,7 +13,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-notificationd";
diff --git a/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix b/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
index e496260b7fe4..f313e289cfb8 100644
--- a/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-openssh-askpass/default.nix
@@ -12,7 +12,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-openssh-askpass";
diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index d352e4bdb268..5ccb08cf5f88 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -31,7 +31,7 @@
   qtwayland,
   solid,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     solid
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-panel";
diff --git a/pkgs/desktops/lxqt/lxqt-policykit/default.nix b/pkgs/desktops/lxqt/lxqt-policykit/default.nix
index 5a632594dde5..91a750dc9e99 100644
--- a/pkgs/desktops/lxqt/lxqt-policykit/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-policykit/default.nix
@@ -16,7 +16,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-policykit";
diff --git a/pkgs/desktops/lxqt/lxqt-powermanagement/default.nix b/pkgs/desktops/lxqt/lxqt-powermanagement/default.nix
index f24d1d62f02e..94709f55d9e1 100644
--- a/pkgs/desktops/lxqt/lxqt-powermanagement/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-powermanagement/default.nix
@@ -15,7 +15,7 @@
   qtwayland,
   solid,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     solid
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-powermanagement";
diff --git a/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix b/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix
index 7efceeb7dad8..33b5103499ab 100644
--- a/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-qtplugin/default.nix
@@ -8,7 +8,7 @@
   libfm-qt,
   libqtxdg,
   lxqt-build-tools,
-  gitUpdater,
+  nix-update-script,
   qtbase,
   qtsvg,
   qttools,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
       --replace-fail "DESTINATION \"\''${QT_PLUGINS_DIR}" "DESTINATION \"$qtPluginPrefix"
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-qtplugin";
diff --git a/pkgs/desktops/lxqt/lxqt-runner/default.nix b/pkgs/desktops/lxqt/lxqt-runner/default.nix
index dd3cb3190bc6..47c846c55011 100644
--- a/pkgs/desktops/lxqt/lxqt-runner/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-runner/default.nix
@@ -18,7 +18,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-runner";
diff --git a/pkgs/desktops/lxqt/lxqt-session/default.nix b/pkgs/desktops/lxqt/lxqt-session/default.nix
index e01b14f30888..83ca2a248b2c 100644
--- a/pkgs/desktops/lxqt/lxqt-session/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-session/default.nix
@@ -19,7 +19,7 @@
   qtxdg-tools,
   wrapQtAppsHook,
   xdg-user-dirs,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     xdg-user-dirs
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-session";
diff --git a/pkgs/desktops/lxqt/lxqt-sudo/default.nix b/pkgs/desktops/lxqt/lxqt-sudo/default.nix
index 0db1cefbafb8..9f8274393038 100644
--- a/pkgs/desktops/lxqt/lxqt-sudo/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-sudo/default.nix
@@ -13,7 +13,7 @@
   qtwayland,
   sudo,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     sudo
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-sudo";
diff --git a/pkgs/desktops/lxqt/lxqt-themes/default.nix b/pkgs/desktops/lxqt/lxqt-themes/default.nix
index 0b90cbfd4a8f..eaf6fd3dca5c 100644
--- a/pkgs/desktops/lxqt/lxqt-themes/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-themes/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   lxqt-build-tools,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     lxqt-build-tools
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-themes";
diff --git a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
index 430cde7762c5..b63fd5ad0597 100644
--- a/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-wayland-session/default.nix
@@ -15,7 +15,7 @@
   qtxdg-tools,
   xdg-user-dirs,
   xkeyboard_config,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
 
   dontWrapQtApps = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/lxqt/lxqt-wayland-session";
diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
index 7ab69bbdd973..09c580a5ed1d 100644
--- a/pkgs/desktops/lxqt/obconf-qt/default.nix
+++ b/pkgs/desktops/lxqt/obconf-qt/default.nix
@@ -14,7 +14,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/lxqt/obconf-qt";
diff --git a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
index 0244300f3ed2..fe5bcfcd095f 100644
--- a/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
+++ b/pkgs/desktops/lxqt/pavucontrol-qt/default.nix
@@ -11,7 +11,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/lxqt/pavucontrol-qt";
diff --git a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
index 4b23fb6e37d5..5eff6be962e2 100644
--- a/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/pcmanfm-qt/default.nix
@@ -16,7 +16,7 @@
   qtwayland,
   qtsvg,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     qtsvg
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   postPatch = ''
     substituteInPlace config/pcmanfm-qt/lxqt/settings.conf.in --replace-fail @LXQT_SHARE_DIR@ /run/current-system/sw/share/lxqt
diff --git a/pkgs/desktops/lxqt/qlipper/default.nix b/pkgs/desktops/lxqt/qlipper/default.nix
index e958658f3c9c..edf462352d99 100644
--- a/pkgs/desktops/lxqt/qlipper/default.nix
+++ b/pkgs/desktops/lxqt/qlipper/default.nix
@@ -6,7 +6,7 @@
   qtbase,
   qttools,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Cross-platform clipboard history applet";
diff --git a/pkgs/desktops/lxqt/qps/default.nix b/pkgs/desktops/lxqt/qps/default.nix
index ea9da54dfb64..f8da27a7ec2f 100644
--- a/pkgs/desktops/lxqt/qps/default.nix
+++ b/pkgs/desktops/lxqt/qps/default.nix
@@ -12,7 +12,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/qps";
diff --git a/pkgs/desktops/lxqt/qterminal/default.nix b/pkgs/desktops/lxqt/qterminal/default.nix
index 823a3b09cc9e..151fbfe046a3 100644
--- a/pkgs/desktops/lxqt/qterminal/default.nix
+++ b/pkgs/desktops/lxqt/qterminal/default.nix
@@ -10,7 +10,7 @@
   qttools,
   qtwayland,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     qtwayland
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   passthru.tests.test = nixosTests.terminal-emulators.qterminal;
 
diff --git a/pkgs/desktops/lxqt/qtermwidget/default.nix b/pkgs/desktops/lxqt/qtermwidget/default.nix
index ac06cab1d053..ac742384446b 100644
--- a/pkgs/desktops/lxqt/qtermwidget/default.nix
+++ b/pkgs/desktops/lxqt/qtermwidget/default.nix
@@ -7,7 +7,7 @@
   qttools,
   lxqt-build-tools,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
   version ? "2.1.0",
 }:
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     qtbase
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/desktops/lxqt/qtxdg-tools/default.nix b/pkgs/desktops/lxqt/qtxdg-tools/default.nix
index 8971a3aa1fe0..c3b7ccd4431d 100644
--- a/pkgs/desktops/lxqt/qtxdg-tools/default.nix
+++ b/pkgs/desktops/lxqt/qtxdg-tools/default.nix
@@ -8,7 +8,7 @@
   qtbase,
   qtsvg,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     qtsvg
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/qtxdg-tools";
diff --git a/pkgs/desktops/lxqt/screengrab/default.nix b/pkgs/desktops/lxqt/screengrab/default.nix
index ac14483f1cea..884f0c387823 100644
--- a/pkgs/desktops/lxqt/screengrab/default.nix
+++ b/pkgs/desktops/lxqt/screengrab/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   autoPatchelfHook,
-  gitUpdater,
+  nix-update-script,
   kwindowsystem,
   libXdmcp,
   libpthreadstubs,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     qtsvg
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/screengrab";
diff --git a/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix b/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix
index 1f31a200f7a7..1e7edb456a40 100644
--- a/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix
+++ b/pkgs/desktops/lxqt/xdg-desktop-portal-lxqt/default.nix
@@ -10,7 +10,7 @@
   menu-cache,
   qtbase,
   wrapQtAppsHook,
-  gitUpdater,
+  nix-update-script,
   extraQtStyles ? [ ],
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     qtbase
   ] ++ extraQtStyles;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/lxqt/xdg-desktop-portal-lxqt";
diff --git a/pkgs/desktops/mate/mate-tweak/default.nix b/pkgs/desktops/mate/mate-tweak/default.nix
index a3b32f0ede77..ec0ba777958c 100644
--- a/pkgs/desktops/mate/mate-tweak/default.nix
+++ b/pkgs/desktops/mate/mate-tweak/default.nix
@@ -10,7 +10,7 @@
   gobject-introspection,
   wrapGAppsHook3,
   glib,
-  gitUpdater,
+  nix-update-script,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -74,7 +74,7 @@ python3Packages.buildPythonApplication rec {
     done
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Tweak tool for the MATE Desktop";
diff --git a/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix b/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
index 8a379d6c8f3a..ef48daecaf24 100644
--- a/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
+++ b/pkgs/desktops/xfce/thunar-plugins/dropbox/default.nix
@@ -8,7 +8,7 @@
   cmake,
   ninja,
   xfce,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     gtk3
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     homepage = "https://github.com/Jeinzi/thunar-dropbox";
diff --git a/pkgs/development/libraries/libiodata/default.nix b/pkgs/development/libraries/libiodata/default.nix
index 5a855f61f462..80838ac11d20 100644
--- a/pkgs/development/libraries/libiodata/default.nix
+++ b/pkgs/development/libraries/libiodata/default.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   fetchpatch,
-  gitUpdater,
+  nix-update-script,
   bison,
   flex,
   qmake,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.IODATA_VERSION = "${finalAttrs.version}";
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Library for reading and writing simple structured data";
diff --git a/pkgs/development/libraries/libproxy/default.nix b/pkgs/development/libraries/libproxy/default.nix
index fe65c9d3bc1e..d398fccc5b25 100644
--- a/pkgs/development/libraries/libproxy/default.nix
+++ b/pkgs/development/libraries/libproxy/default.nix
@@ -6,7 +6,7 @@
   duktape,
   fetchFromGitHub,
   gi-docgen,
-  gitUpdater,
+  nix-update-script,
   glib,
   gobject-introspection,
   gsettings-desktop-schemas,
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     updateScript =
       let
-        updateSource = gitUpdater { };
+        updateSource = nix-update-script { };
         updatePatch = _experimental-update-script-combinators.copyAttrOutputToFile "libproxy.hardcodeGsettingsPatch" ./hardcode-gsettings.patch;
       in
       _experimental-update-script-combinators.sequence [
diff --git a/pkgs/development/libraries/libqofono/default.nix b/pkgs/development/libraries/libqofono/default.nix
index 04acf0639767..4e15e868db57 100644
--- a/pkgs/development/libraries/libqofono/default.nix
+++ b/pkgs/development/libraries/libqofono/default.nix
@@ -3,7 +3,7 @@
   substituteAll,
   mkDerivation,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   mobile-broadband-provider-info,
   qmake,
   qtbase,
@@ -49,7 +49,7 @@ mkDerivation rec {
     qtdeclarative
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Library for accessing the ofono daemon, and declarative plugin for it";
diff --git a/pkgs/development/libraries/qmenumodel/default.nix b/pkgs/development/libraries/qmenumodel/default.nix
index 16e23abcc34a..382b3ea2d61b 100644
--- a/pkgs/development/libraries/qmenumodel/default.nix
+++ b/pkgs/development/libraries/qmenumodel/default.nix
@@ -2,7 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   testers,
   cmake,
   cmake-extras,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/development/libraries/yaml-cpp/default.nix b/pkgs/development/libraries/yaml-cpp/default.nix
index 75941866b604..16cdacdbadb2 100644
--- a/pkgs/development/libraries/yaml-cpp/default.nix
+++ b/pkgs/development/libraries/yaml-cpp/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   cmake,
   static ? stdenv.hostPlatform.isStatic,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "YAML parser and emitter for C++";
diff --git a/pkgs/development/ocaml-modules/angstrom/default.nix b/pkgs/development/ocaml-modules/angstrom/default.nix
index 423267fb2b1b..adf1f04d2eb8 100644
--- a/pkgs/development/ocaml-modules/angstrom/default.nix
+++ b/pkgs/development/ocaml-modules/angstrom/default.nix
@@ -7,7 +7,7 @@
   alcotest,
   bigstringaf,
   ppx_let,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildDunePackage rec {
@@ -31,7 +31,7 @@ buildDunePackage rec {
   propagatedBuildInputs = [ bigstringaf ];
   doCheck = lib.versionAtLeast ocaml.version "4.08";
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/inhabitedtype/angstrom";
diff --git a/pkgs/development/ocaml-modules/earlybird/default.nix b/pkgs/development/ocaml-modules/earlybird/default.nix
index 4d07d9a35d91..6b84332246cc 100644
--- a/pkgs/development/ocaml-modules/earlybird/default.nix
+++ b/pkgs/development/ocaml-modules/earlybird/default.nix
@@ -15,7 +15,7 @@
   path_glob,
   ppx_deriving_yojson,
   ppx_optcomp,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildDunePackage rec {
@@ -48,7 +48,7 @@ buildDunePackage rec {
     ppx_optcomp
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     homepage = "https://github.com/hackwaly/ocamlearlybird";
diff --git a/pkgs/development/ocaml-modules/mdx/default.nix b/pkgs/development/ocaml-modules/mdx/default.nix
index aa9f43a7e4aa..ac5d820f3aa2 100644
--- a/pkgs/development/ocaml-modules/mdx/default.nix
+++ b/pkgs/development/ocaml-modules/mdx/default.nix
@@ -1,7 +1,7 @@
 { lib, fetchurl, buildDunePackage, ocaml, findlib
 , alcotest
 , astring, cppo, fmt, logs, ocaml-version, camlp-streams, lwt, re, csexp
-, gitUpdater
+, nix-update-script
 }:
 
 buildDunePackage rec {
@@ -31,7 +31,7 @@ buildDunePackage rec {
     runHook postInstall
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Executable OCaml code blocks inside markdown files";
diff --git a/pkgs/development/ocaml-modules/patch/default.nix b/pkgs/development/ocaml-modules/patch/default.nix
index 2615b3d3e4ac..0745a23a6036 100644
--- a/pkgs/development/ocaml-modules/patch/default.nix
+++ b/pkgs/development/ocaml-modules/patch/default.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
-  gitUpdater,
+  nix-update-script,
   alcotest,
   crowbar,
 }:
@@ -25,7 +25,7 @@ buildDunePackage rec {
     crowbar
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Patch library purely in OCaml";
diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
index b733001945dc..7aa1ba8d9775 100644
--- a/pkgs/development/ocaml-modules/raylib/default.nix
+++ b/pkgs/development/ocaml-modules/raylib/default.nix
@@ -6,7 +6,7 @@
   ctypes,
   integers,
   patch,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildDunePackage rec {
@@ -29,7 +29,7 @@ buildDunePackage rec {
     patch
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "OCaml bindings for Raylib (5.0.0)";
diff --git a/pkgs/development/perl-modules/WWW-YoutubeViewer/default.nix b/pkgs/development/perl-modules/WWW-YoutubeViewer/default.nix
index 0669f5b7c7af..35e5f156a78a 100644
--- a/pkgs/development/perl-modules/WWW-YoutubeViewer/default.nix
+++ b/pkgs/development/perl-modules/WWW-YoutubeViewer/default.nix
@@ -8,7 +8,7 @@
   LWPProtocolHttps,
   DataDump,
   JSON,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPerlPackage rec {
@@ -33,7 +33,7 @@ buildPerlPackage rec {
     shortenPerlShebang $out/bin/youtube-viewer
   '';
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Lightweight application for searching and streaming videos from YouTube";
diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
index a5767f934cbc..05a09124bdb2 100644
--- a/pkgs/development/perl-modules/strip-nondeterminism/default.nix
+++ b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
@@ -8,7 +8,7 @@
   ArchiveCpio,
   SubOverride,
   shortenPerlShebang,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPerlPackage rec {
@@ -66,7 +66,7 @@ buildPerlPackage rec {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
diff --git a/pkgs/development/python-modules/cobble/default.nix b/pkgs/development/python-modules/cobble/default.nix
index efdbee174342..1605f82b6109 100644
--- a/pkgs/development/python-modules/cobble/default.nix
+++ b/pkgs/development/python-modules/cobble/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     "test_sub_sub_classes_are_included_in_abc"
   ];
 
-  passthru.updateScripts = gitUpdater { };
+  passthru.updateScripts = nix-update-script { };
 
   meta = {
     description = "Create Python data objects";
diff --git a/pkgs/development/python-modules/exiv2/default.nix b/pkgs/development/python-modules/exiv2/default.nix
index 0ca80a01bb97..7c91b546fe76 100644
--- a/pkgs/development/python-modules/exiv2/default.nix
+++ b/pkgs/development/python-modules/exiv2/default.nix
@@ -4,7 +4,7 @@
   exiv2,
   gettext,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   buildPythonPackage,
   setuptools,
   toml,
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     "-v"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Low level Python interface to the Exiv2 C++ library";
diff --git a/pkgs/development/python-modules/funk/default.nix b/pkgs/development/python-modules/funk/default.nix
index 74a619639211..960ddb1e42a7 100644
--- a/pkgs/development/python-modules/funk/default.nix
+++ b/pkgs/development/python-modules/funk/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   precisely,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -28,7 +28,7 @@ buildPythonPackage rec {
   # Disabling tests, they rely on Nose which is outdated and not supported
   doCheck = false;
 
-  passthru.updateScripts = gitUpdater { };
+  passthru.updateScripts = nix-update-script { };
 
   meta = {
     description = "A mocking framework for Python, influenced by JMock";
diff --git a/pkgs/development/python-modules/jsonslicer/default.nix b/pkgs/development/python-modules/jsonslicer/default.nix
index 73250a986437..a48f5b379de5 100644
--- a/pkgs/development/python-modules/jsonslicer/default.nix
+++ b/pkgs/development/python-modules/jsonslicer/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   pytestCheckHook,
   unittestCheckHook,
   setuptools,
@@ -36,7 +36,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "jsonslicer" ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Stream JSON parser for Python";
diff --git a/pkgs/development/python-modules/mammoth/default.nix b/pkgs/development/python-modules/mammoth/default.nix
index edb1a5299e50..c1f2c4a49a54 100644
--- a/pkgs/development/python-modules/mammoth/default.nix
+++ b/pkgs/development/python-modules/mammoth/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
   spur,
   tempman,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -45,7 +45,7 @@ buildPythonPackage rec {
     export PATH=$out/bin:$PATH
   '';
 
-  passthru.updateScripts = gitUpdater { };
+  passthru.updateScripts = nix-update-script { };
 
   meta = {
     description = "Convert Word documents (.docx files) to HTML";
diff --git a/pkgs/development/python-modules/markitdown/default.nix b/pkgs/development/python-modules/markitdown/default.nix
index a52844307a57..d6e8a43724b6 100644
--- a/pkgs/development/python-modules/markitdown/default.nix
+++ b/pkgs/development/python-modules/markitdown/default.nix
@@ -20,7 +20,7 @@
   speechrecognition,
   youtube-transcript-api,
   pytestCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage {
@@ -65,7 +65,7 @@ buildPythonPackage {
     "test_markitdown_remote"
   ];
 
-  passthru.updateScripts = gitUpdater { };
+  passthru.updateScripts = nix-update-script { };
 
   meta = {
     description = "Python tool for converting files and office documents to Markdown";
diff --git a/pkgs/development/python-modules/orange-canvas-core/default.nix b/pkgs/development/python-modules/orange-canvas-core/default.nix
index 354e8e5d4f48..c30d4dca3789 100644
--- a/pkgs/development/python-modules/orange-canvas-core/default.nix
+++ b/pkgs/development/python-modules/orange-canvas-core/default.nix
@@ -27,7 +27,7 @@
   pytestCheckHook,
 
   stdenv,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -88,7 +88,7 @@ buildPythonPackage rec {
     "test_widgettoolgrid"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   disabledTestPaths = [ "orangecanvas/canvas/items/tests/test_graphicstextitem.py" ];
 
diff --git a/pkgs/development/python-modules/orange-widget-base/default.nix b/pkgs/development/python-modules/orange-widget-base/default.nix
index fe80dff8d07a..3b5100451bbf 100644
--- a/pkgs/development/python-modules/orange-widget-base/default.nix
+++ b/pkgs/development/python-modules/orange-widget-base/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  gitUpdater,
+  nix-update-script,
   stdenv,
   buildPythonPackage,
   setuptools,
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     "orangewidget/tests/test_widget.py"
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Implementation of the base OWBaseWidget class and utilities for use in Orange Canvas workflows";
diff --git a/pkgs/development/python-modules/orange3/default.nix b/pkgs/development/python-modules/orange3/default.nix
index c98128db9d73..73b803e6bdde 100644
--- a/pkgs/development/python-modules/orange3/default.nix
+++ b/pkgs/development/python-modules/orange3/default.nix
@@ -49,7 +49,7 @@
   makeDesktopItem,
 
   # passthru
-  gitUpdater,
+  nix-update-script,
   python,
   pytest-qt,
   pytestCheckHook,
@@ -171,7 +171,7 @@ let
     '';
 
     passthru = {
-      updateScript = gitUpdater { };
+      updateScript = nix-update-script { };
       tests.unittests = stdenv.mkDerivation {
         name = "${self.name}-tests";
         inherit (self) src;
diff --git a/pkgs/development/python-modules/precisely/default.nix b/pkgs/development/python-modules/precisely/default.nix
index 76300d76ff67..b23915694ea1 100644
--- a/pkgs/development/python-modules/precisely/default.nix
+++ b/pkgs/development/python-modules/precisely/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   # Tests are outdated and based on Nose, which is not supported anymore.
   doCheck = false;
 
-  passthru.updateScripts = gitUpdater { };
+  passthru.updateScripts = nix-update-script { };
 
   meta = {
     description = "Matcher library for Python";
diff --git a/pkgs/development/python-modules/tempman/default.nix b/pkgs/development/python-modules/tempman/default.nix
index 1b6780adff64..3740714b64c5 100644
--- a/pkgs/development/python-modules/tempman/default.nix
+++ b/pkgs/development/python-modules/tempman/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   # Disabling tests, they rely on dependencies that are outdated and not supported
   doCheck = false;
 
-  passthru.updateScripts = gitUpdater { };
+  passthru.updateScripts = nix-update-script { };
 
   meta = {
     description = "Create and clean up temporary directories";
diff --git a/pkgs/development/python-modules/trubar/default.nix b/pkgs/development/python-modules/trubar/default.nix
index 416aaf75c985..73cdc8411ef5 100644
--- a/pkgs/development/python-modules/trubar/default.nix
+++ b/pkgs/development/python-modules/trubar/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
-  gitUpdater,
+  nix-update-script,
   pytestCheckHook,
   libcst,
   pyyaml,
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Utility for translation of strings and f-strings in Python files";
diff --git a/pkgs/development/python-modules/xmpppy/default.nix b/pkgs/development/python-modules/xmpppy/default.nix
index 652eb92f2c00..7cc99c5c5d25 100644
--- a/pkgs/development/python-modules/xmpppy/default.nix
+++ b/pkgs/development/python-modules/xmpppy/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   six,
   setuptools,
 }:
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "Python 2/3 implementation of XMPP";
diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
index ceaa4a8ea65a..8f64decc4f5e 100644
--- a/pkgs/development/tools/analysis/clazy/default.nix
+++ b/pkgs/development/tools/analysis/clazy/default.nix
@@ -6,7 +6,7 @@
   cmake,
   makeWrapper,
   versionCheckHook,
-  gitUpdater,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   doInstallCheck = true;
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
index 2057bb0c8f3e..892ddc2034b3 100644
--- a/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
+++ b/pkgs/development/tools/ocaml/ocaml-recovery-parser/default.nix
@@ -6,7 +6,7 @@
   fix,
   menhirLib,
   menhirSdk,
-  gitUpdater,
+  nix-update-script,
 }:
 
 lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
@@ -33,7 +33,7 @@ lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
       menhirSdk
     ];
 
-    passthru.updateScript = gitUpdater { };
+    passthru.updateScript = nix-update-script { };
 
     meta = with lib; {
       description = "Simple fork of OCaml parser with support for error recovery";
diff --git a/pkgs/games/legendary-gl/default.nix b/pkgs/games/legendary-gl/default.nix
index 7888c2111f51..7b74bfc87f81 100644
--- a/pkgs/games/legendary-gl/default.nix
+++ b/pkgs/games/legendary-gl/default.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  gitUpdater,
+  nix-update-script,
   fetchFromGitHub,
   buildPythonApplication,
   pythonOlder,
@@ -39,5 +39,5 @@ buildPythonApplication rec {
     mainProgram = "legendary";
   };
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 }
diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
index 340e1bbf68b0..c208b3cd03e2 100644
--- a/pkgs/games/openxray/default.nix
+++ b/pkgs/games/openxray/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   cmake,
   glew,
   liblockfile,
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
   # dlopens its own libraries, relies on rpath not having its prefix stripped
   dontPatchELF = true;
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     mainProgram = "xr_3da";
diff --git a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix b/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
index 2360944e555d..7ca8a3850fec 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_libversion.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gitUpdater,
+  nix-update-script,
   pkg-config,
   postgresql,
   libversion,
@@ -28,7 +28,7 @@ buildPostgresqlExtension (finalAttrs: {
     libversion
   ];
 
-  passthru.updateScript = gitUpdater { };
+  passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
     description = "PostgreSQL extension with support for version string comparison";
diff --git a/pkgs/servers/tang/default.nix b/pkgs/servers/tang/default.nix
index 76b95aa942e8..3a82864e6706 100644
--- a/pkgs/servers/tang/default.nix
+++ b/pkgs/servers/tang/default.nix
@@ -13,7 +13,7 @@
   makeWrapper,
   testers,
   tang,
-  gitUpdater,
+  nix-update-script,
   nixosTests,
 }:
 
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
         version = "tangd ${version}";
       };
     };
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
   };
 
   meta = {
diff --git a/pkgs/tools/games/alice-tools/default.nix b/pkgs/tools/games/alice-tools/default.nix
index 7964aa77c38a..f2835120fd5a 100644
--- a/pkgs/tools/games/alice-tools/default.nix
+++ b/pkgs/tools/games/alice-tools/default.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  gitUpdater,
+  nix-update-script,
   testers,
   fetchFromGitHub,
   meson,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
   passthru = {
-    updateScript = gitUpdater { };
+    updateScript = nix-update-script { };
     tests.version = testers.testVersion {
       package = finalAttrs.finalPackage;
       command =
