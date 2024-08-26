From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: decomissionate urandom
Date: Mon, 26 Aug 2024 14:03:30 +0000
Message-ID: <337478.patch.0e48d6c721c1@nixpkgs.nixlore.dev>
In-Reply-To: <337478@nixpkgs.nixlore.dev>
References: <337478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337478/commits/0e48d6c721c1fd1ff625bd3f8a28a1c76ee24390
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since urandom is inactive.
---
 pkgs/applications/audio/aaxtomp3/default.nix                    | 2 +-
 pkgs/applications/display-managers/emptty/default.nix           | 2 +-
 pkgs/applications/graphics/json-plot/default.nix                | 2 +-
 pkgs/applications/misc/emoji-picker/default.nix                 | 2 +-
 pkgs/applications/misc/gostatic/default.nix                     | 2 +-
 pkgs/applications/networking/avalanchego/default.nix            | 2 +-
 pkgs/applications/networking/cluster/calico/default.nix         | 2 +-
 pkgs/applications/networking/cluster/inframap/default.nix       | 2 +-
 pkgs/applications/networking/cluster/rke/default.nix            | 2 +-
 pkgs/applications/networking/coreth/default.nix                 | 2 +-
 .../networking/instant-messengers/signal-desktop/generic.nix    | 2 +-
 pkgs/applications/networking/netmaker/default.nix               | 2 +-
 pkgs/applications/networking/wgnord/default.nix                 | 2 +-
 pkgs/applications/office/pdfmm/default.nix                      | 2 +-
 pkgs/applications/office/rime-cli/default.nix                   | 2 +-
 pkgs/applications/system/booster/default.nix                    | 2 +-
 pkgs/applications/system/mgmt/default.nix                       | 2 +-
 pkgs/applications/system/zxfer/default.nix                      | 2 +-
 pkgs/applications/version-management/deepgit/default.nix        | 2 +-
 pkgs/applications/virtualization/toolbox/default.nix            | 2 +-
 pkgs/by-name/al/allmark/package.nix                             | 1 -
 pkgs/by-name/di/dissent/package.nix                             | 2 +-
 pkgs/by-name/fo/forgejo/generic.nix                             | 2 +-
 pkgs/by-name/go/govers/package.nix                              | 1 -
 pkgs/by-name/ka/karmor/package.nix                              | 2 +-
 pkgs/by-name/oh/oh-my-posh/package.nix                          | 2 +-
 pkgs/by-name/wt/wtwitch/package.nix                             | 2 +-
 pkgs/development/compilers/gnostic/default.nix                  | 2 +-
 pkgs/development/tools/coder/default.nix                        | 2 +-
 pkgs/development/tools/database/vitess/default.nix              | 2 +-
 pkgs/development/tools/devbox/default.nix                       | 2 +-
 pkgs/development/tools/gotags/default.nix                       | 2 +-
 pkgs/development/tools/gotestfmt/default.nix                    | 2 +-
 pkgs/development/tools/kubernetes-code-generator/default.nix    | 2 +-
 pkgs/development/tools/parsing/nex/default.nix                  | 2 +-
 pkgs/development/web/publii/default.nix                         | 2 +-
 pkgs/servers/imaginary/default.nix                              | 2 +-
 pkgs/servers/olaris/default.nix                                 | 2 +-
 pkgs/servers/web-apps/5etools/default.nix                       | 2 +-
 pkgs/servers/web-apps/linx-server/default.nix                   | 2 +-
 pkgs/tools/games/steamtinkerlaunch/default.nix                  | 2 +-
 pkgs/tools/misc/otel-cli/default.nix                            | 2 +-
 pkgs/tools/networking/ivpn/default.nix                          | 2 +-
 pkgs/tools/networking/popura/default.nix                        | 2 +-
 pkgs/tools/security/argocd-vault-plugin/default.nix             | 2 +-
 pkgs/tools/security/crowdsec/default.nix                        | 2 +-
 pkgs/tools/security/gotrue/default.nix                          | 2 +-
 pkgs/tools/security/gotrue/supabase.nix                         | 2 +-
 pkgs/tools/security/osv-scanner/default.nix                     | 2 +-
 pkgs/tools/system/jobber/default.nix                            | 2 +-
 pkgs/tools/virtualization/dockstarter/default.nix               | 2 +-
 51 files changed, 49 insertions(+), 51 deletions(-)

diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
index 59bd228d4751..c4ab6f507b0a 100644
--- a/pkgs/applications/audio/aaxtomp3/default.nix
+++ b/pkgs/applications/audio/aaxtomp3/default.nix
@@ -73,6 +73,6 @@ resholve.mkDerivation rec {
     description = "Convert Audible's .aax filetype to MP3, FLAC, M4A, or OPUS";
     homepage = "https://krumpetpirate.github.io/AAXtoMP3";
     license = licenses.wtfpl;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/display-managers/emptty/default.nix b/pkgs/applications/display-managers/emptty/default.nix
index eb25c1b10905..cc1793a3c9e7 100644
--- a/pkgs/applications/display-managers/emptty/default.nix
+++ b/pkgs/applications/display-managers/emptty/default.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
     description = "Dead simple CLI Display Manager on TTY";
     homepage = "https://github.com/tvrzna/emptty";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     # many undefined functions
     broken = stdenv.isDarwin;
     mainProgram = "emptty";
diff --git a/pkgs/applications/graphics/json-plot/default.nix b/pkgs/applications/graphics/json-plot/default.nix
index b7d880ce42f2..c2204dc9d297 100644
--- a/pkgs/applications/graphics/json-plot/default.nix
+++ b/pkgs/applications/graphics/json-plot/default.nix
@@ -30,7 +30,7 @@ buildGoModule rec {
     description = "Dead simple terminal plots from JSON (or CSV) data. Bar charts, line charts, scatter plots, histograms and heatmaps are supported";
     homepage = "https://github.com/sgreben/jp";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "jp";
   };
 }
diff --git a/pkgs/applications/misc/emoji-picker/default.nix b/pkgs/applications/misc/emoji-picker/default.nix
index 6a6d9a4815b0..0c8fc849f0b2 100644
--- a/pkgs/applications/misc/emoji-picker/default.nix
+++ b/pkgs/applications/misc/emoji-picker/default.nix
@@ -21,7 +21,7 @@ buildGoModule rec {
     description = "CLI Emoji Picker";
     homepage = "https://github.com/bcongdon/ep";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "ep";
   };
 }
diff --git a/pkgs/applications/misc/gostatic/default.nix b/pkgs/applications/misc/gostatic/default.nix
index b7967f6f4e4f..38b44807038e 100644
--- a/pkgs/applications/misc/gostatic/default.nix
+++ b/pkgs/applications/misc/gostatic/default.nix
@@ -20,7 +20,7 @@ buildGoModule rec {
     description = "Fast static site generator";
     homepage = "https://github.com/piranha/gostatic";
     license = licenses.isc;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "gostatic";
   };
 }
diff --git a/pkgs/applications/networking/avalanchego/default.nix b/pkgs/applications/networking/avalanchego/default.nix
index 2eea332239ce..df8e14616fd8 100644
--- a/pkgs/applications/networking/avalanchego/default.nix
+++ b/pkgs/applications/networking/avalanchego/default.nix
@@ -39,7 +39,7 @@ buildGoModule rec {
     homepage = "https://github.com/ava-labs/avalanchego";
     changelog = "https://github.com/ava-labs/avalanchego/releases/tag/v${version}";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ urandom qjoly ];
+    maintainers = with maintainers; [ qjoly ];
     mainProgram = "avalanchego";
   };
 }
diff --git a/pkgs/applications/networking/cluster/calico/default.nix b/pkgs/applications/networking/cluster/calico/default.nix
index d5afb172885b..461ab23e324a 100644
--- a/pkgs/applications/networking/cluster/calico/default.nix
+++ b/pkgs/applications/networking/cluster/calico/default.nix
@@ -22,7 +22,7 @@ builtins.mapAttrs (pname: { doCheck ? true, mainProgram ? pname, subPackages }:
     changelog = "https://github.com/projectcalico/calico/releases/tag/v${version}";
     description = "Cloud native networking and network security";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     platforms = platforms.linux;
     inherit mainProgram;
   };
diff --git a/pkgs/applications/networking/cluster/inframap/default.nix b/pkgs/applications/networking/cluster/inframap/default.nix
index e1aca0a9301b..7dc5d532fa6c 100644
--- a/pkgs/applications/networking/cluster/inframap/default.nix
+++ b/pkgs/applications/networking/cluster/inframap/default.nix
@@ -25,6 +25,6 @@ buildGoModule rec {
     description = "Read your tfstate or HCL to generate a graph specific for each provider, showing only the resources that are most important/relevant";
     homepage = "https://github.com/cycloidio/inframap";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/cluster/rke/default.nix b/pkgs/applications/networking/cluster/rke/default.nix
index 3f44a9cff710..5a68330308fe 100644
--- a/pkgs/applications/networking/cluster/rke/default.nix
+++ b/pkgs/applications/networking/cluster/rke/default.nix
@@ -23,6 +23,6 @@ buildGoModule rec {
     mainProgram = "rke";
     changelog = "https://github.com/rancher/rke/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/coreth/default.nix b/pkgs/applications/networking/coreth/default.nix
index b98e308f6b72..4560fedf32c2 100644
--- a/pkgs/applications/networking/coreth/default.nix
+++ b/pkgs/applications/networking/coreth/default.nix
@@ -39,6 +39,6 @@ buildGoModule rec {
     homepage = "https://github.com/ava-labs/coreth";
     changelog = "https://github.com/ava-labs/coreth/releases/tag/v${version}";
     license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
index 558ace43ec16..80d7092033e1 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/generic.nix
@@ -181,7 +181,7 @@ stdenv.mkDerivation rec {
     homepage = "https://signal.org/";
     changelog = "https://github.com/signalapp/Signal-Desktop/releases/tag/v${version}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ eclairevoyant mic92 equirosa urandom bkchr teutat3s ];
+    maintainers = with lib.maintainers; [ eclairevoyant mic92 equirosa bkchr teutat3s ];
     mainProgram = pname;
     platforms = [ "x86_64-linux" "aarch64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/applications/networking/netmaker/default.nix b/pkgs/applications/networking/netmaker/default.nix
index 37fc5bdb25aa..6eb92ab1612e 100644
--- a/pkgs/applications/networking/netmaker/default.nix
+++ b/pkgs/applications/networking/netmaker/default.nix
@@ -38,7 +38,7 @@ buildGoModule rec {
     homepage = "https://netmaker.io";
     changelog = "https://github.com/gravitl/netmaker/-/releases/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom qjoly ];
+    maintainers = with maintainers; [ qjoly ];
     mainProgram = "netmaker";
   };
 }
diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
index 9f781d713873..87aa203b658f 100644
--- a/pkgs/applications/networking/wgnord/default.nix
+++ b/pkgs/applications/networking/wgnord/default.nix
@@ -59,7 +59,7 @@ resholve.mkDerivation rec {
     description = "NordVPN Wireguard (NordLynx) client in POSIX shell";
     homepage = "https://github.com/phirecc/wgnord";
     changelog = "https://github.com/phirecc/wgnord/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     license = licenses.mit;
     mainProgram = "wgnord";
     platforms = platforms.linux;
diff --git a/pkgs/applications/office/pdfmm/default.nix b/pkgs/applications/office/pdfmm/default.nix
index 9f4f17f893c9..e44fafae08af 100644
--- a/pkgs/applications/office/pdfmm/default.nix
+++ b/pkgs/applications/office/pdfmm/default.nix
@@ -52,7 +52,7 @@ resholve.mkDerivation rec {
     description = "Graphical assistant to reduce the size of a PDF file";
     homepage = "https://github.com/jpfleury/pdfmm";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "pdfmm";
     platforms = platforms.linux ++ platforms.darwin;
   };
diff --git a/pkgs/applications/office/rime-cli/default.nix b/pkgs/applications/office/rime-cli/default.nix
index 9c89db212595..6bb67f917814 100644
--- a/pkgs/applications/office/rime-cli/default.nix
+++ b/pkgs/applications/office/rime-cli/default.nix
@@ -18,7 +18,7 @@ buildGoModule rec {
     changelog = "https://github.com/puddinging/rime-cli/releases/tag/v${version}";
     description = "Command line tool to add customized vocabulary for Rime IME";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "rime-cli";
   };
 }
diff --git a/pkgs/applications/system/booster/default.nix b/pkgs/applications/system/booster/default.nix
index c211a53bdc56..66031b88df4b 100644
--- a/pkgs/applications/system/booster/default.nix
+++ b/pkgs/applications/system/booster/default.nix
@@ -52,7 +52,7 @@ buildGoModule rec {
     description = "Fast and secure initramfs generator";
     homepage = "https://github.com/anatol/booster";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "init";
   };
 }
diff --git a/pkgs/applications/system/mgmt/default.nix b/pkgs/applications/system/mgmt/default.nix
index bfa85ef566fd..b064ab46c166 100644
--- a/pkgs/applications/system/mgmt/default.nix
+++ b/pkgs/applications/system/mgmt/default.nix
@@ -62,7 +62,7 @@ buildGoModule rec {
     description = "Next generation distributed, event-driven, parallel config management!";
     homepage = "https://mgmtconfig.com";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "mgmt";
   };
 }
diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
index 802688cad583..f86161358aa2 100644
--- a/pkgs/applications/system/zxfer/default.nix
+++ b/pkgs/applications/system/zxfer/default.nix
@@ -81,7 +81,7 @@ resholve.mkDerivation rec {
     homepage = "https://github.com/allanjude/zxfer";
     changelog = "https://github.com/allanjude/zxfer/releases/tag/v${version}";
     license = licenses.bsd2;
-    maintainers = with lib.maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "zxfer";
   };
 }
diff --git a/pkgs/applications/version-management/deepgit/default.nix b/pkgs/applications/version-management/deepgit/default.nix
index acaf26b2c5c8..9537178e26bc 100644
--- a/pkgs/applications/version-management/deepgit/default.nix
+++ b/pkgs/applications/version-management/deepgit/default.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.syntevo.com/deepgit";
     changelog = "https://www.syntevo.com/deepgit/changelog.txt";
     license = licenses.unfree;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "deepgit";
   };
diff --git a/pkgs/applications/virtualization/toolbox/default.nix b/pkgs/applications/virtualization/toolbox/default.nix
index 75b7f41c7e78..74798c9d1f44 100644
--- a/pkgs/applications/virtualization/toolbox/default.nix
+++ b/pkgs/applications/virtualization/toolbox/default.nix
@@ -46,7 +46,7 @@ buildGoModule rec {
     changelog = "https://github.com/containers/toolbox/releases/tag/${version}";
     description = "Tool for containerized command line environments on Linux";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "toolbox";
   };
 }
diff --git a/pkgs/by-name/al/allmark/package.nix b/pkgs/by-name/al/allmark/package.nix
index 1fcdfce5f6bd..35aa70f57238 100644
--- a/pkgs/by-name/al/allmark/package.nix
+++ b/pkgs/by-name/al/allmark/package.nix
@@ -32,7 +32,6 @@ buildGoModule rec {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       luftmensch-luftmensch
-      urandom
     ];
     mainProgram = "allmark";
   };
diff --git a/pkgs/by-name/di/dissent/package.nix b/pkgs/by-name/di/dissent/package.nix
index ecc1b68c50d4..3701d6a3a171 100644
--- a/pkgs/by-name/di/dissent/package.nix
+++ b/pkgs/by-name/di/dissent/package.nix
@@ -54,6 +54,6 @@ buildGoModule rec {
     homepage = "https://github.com/diamondburned/dissent";
     license = with licenses; [ gpl3Plus cc0 ];
     mainProgram = "dissent";
-    maintainers = with maintainers; [ hmenke urandom aleksana ];
+    maintainers = with maintainers; [ hmenke aleksana ];
   };
 }
diff --git a/pkgs/by-name/fo/forgejo/generic.nix b/pkgs/by-name/fo/forgejo/generic.nix
index a2a1e51850bc..d8b857df4563 100644
--- a/pkgs/by-name/fo/forgejo/generic.nix
+++ b/pkgs/by-name/fo/forgejo/generic.nix
@@ -157,7 +157,7 @@ buildGoModule rec {
     homepage = "https://forgejo.org";
     changelog = "https://codeberg.org/forgejo/forgejo/releases/tag/${src.rev}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ emilylange urandom bendlas adamcstephens ];
+    maintainers = with lib.maintainers; [ emilylange bendlas adamcstephens ];
     broken = stdenv.isDarwin;
     mainProgram = "gitea";
   };
diff --git a/pkgs/by-name/go/govers/package.nix b/pkgs/by-name/go/govers/package.nix
index eb483438acc0..44d287bab392 100644
--- a/pkgs/by-name/go/govers/package.nix
+++ b/pkgs/by-name/go/govers/package.nix
@@ -32,7 +32,6 @@ buildGoModule {
     mainProgram = "govers";
     maintainers = with lib.maintainers; [
       luftmensch-luftmensch
-      urandom
     ];
   };
 }
diff --git a/pkgs/by-name/ka/karmor/package.nix b/pkgs/by-name/ka/karmor/package.nix
index eb2722b34150..77ff2b347603 100644
--- a/pkgs/by-name/ka/karmor/package.nix
+++ b/pkgs/by-name/ka/karmor/package.nix
@@ -52,6 +52,6 @@ buildGoModule rec {
     homepage = "https://kubearmor.io";
     changelog = "https://github.com/kubearmor/kubearmor-client/releases/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom kashw2 ];
+    maintainers = with maintainers; [ kashw2 ];
   };
 }
diff --git a/pkgs/by-name/oh/oh-my-posh/package.nix b/pkgs/by-name/oh/oh-my-posh/package.nix
index c212aaa2e32c..2ec956b619c9 100644
--- a/pkgs/by-name/oh/oh-my-posh/package.nix
+++ b/pkgs/by-name/oh/oh-my-posh/package.nix
@@ -57,6 +57,6 @@ buildGoModule rec {
     homepage = "https://ohmyposh.dev";
     changelog = "https://github.com/JanDeDobbeleer/oh-my-posh/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ lucperkins urandom ];
+    maintainers = with maintainers; [ lucperkins ];
   };
 }
diff --git a/pkgs/by-name/wt/wtwitch/package.nix b/pkgs/by-name/wt/wtwitch/package.nix
index 0035e184540c..7e81131cdcbd 100644
--- a/pkgs/by-name/wt/wtwitch/package.nix
+++ b/pkgs/by-name/wt/wtwitch/package.nix
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     description = "Terminal user interface for Twitch";
     homepage = "https://github.com/krathalan/wtwitch";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     platforms = platforms.all;
     mainProgram = "wtwitch";
   };
diff --git a/pkgs/development/compilers/gnostic/default.nix b/pkgs/development/compilers/gnostic/default.nix
index e6c2b665c215..c7a16c4f1949 100644
--- a/pkgs/development/compilers/gnostic/default.nix
+++ b/pkgs/development/compilers/gnostic/default.nix
@@ -21,6 +21,6 @@ buildGoModule rec {
     description = "Compiler for APIs described by the OpenAPI Specification with plugins for code generation and other API support tasks";
     changelog = "https://github.com/google/gnostic/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/coder/default.nix b/pkgs/development/tools/coder/default.nix
index 74044655dc2b..c67060cb9a47 100644
--- a/pkgs/development/tools/coder/default.nix
+++ b/pkgs/development/tools/coder/default.nix
@@ -96,7 +96,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://coder.com";
     license = lib.licenses.agpl3Only;
     mainProgram = "coder";
-    maintainers = with lib.maintainers; [ ghuntley kylecarbs urandom ];
+    maintainers = with lib.maintainers; [ ghuntley kylecarbs ];
   };
 
   passthru = {
diff --git a/pkgs/development/tools/database/vitess/default.nix b/pkgs/development/tools/database/vitess/default.nix
index 09969c80c4e3..32588cd05135 100644
--- a/pkgs/development/tools/database/vitess/default.nix
+++ b/pkgs/development/tools/database/vitess/default.nix
@@ -25,6 +25,6 @@ buildGoModule rec {
     changelog = "https://github.com/vitessio/vitess/releases/tag/v${version}";
     description = "Database clustering system for horizontal scaling of MySQL";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/devbox/default.nix b/pkgs/development/tools/devbox/default.nix
index 59200d18b259..8d187ecde113 100644
--- a/pkgs/development/tools/devbox/default.nix
+++ b/pkgs/development/tools/devbox/default.nix
@@ -38,6 +38,6 @@ buildGoModule rec {
     description = "Instant, easy, predictable shells and containers";
     homepage = "https://www.jetpack.io/devbox";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom lagoja ];
+    maintainers = with maintainers; [ lagoja ];
   };
 }
diff --git a/pkgs/development/tools/gotags/default.nix b/pkgs/development/tools/gotags/default.nix
index f73bfa69693d..2f00e1a4d206 100644
--- a/pkgs/development/tools/gotags/default.nix
+++ b/pkgs/development/tools/gotags/default.nix
@@ -28,6 +28,6 @@ buildGoModule rec {
     mainProgram = "gotags";
     homepage = "https://github.com/jstemmer/gotags";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/gotestfmt/default.nix b/pkgs/development/tools/gotestfmt/default.nix
index 0bd71fd5ea58..30a037386fe7 100644
--- a/pkgs/development/tools/gotestfmt/default.nix
+++ b/pkgs/development/tools/gotestfmt/default.nix
@@ -18,6 +18,6 @@ buildGoModule rec {
     homepage = "https://github.com/gotesttools/gotestfmt";
     changelog = "https://github.com/GoTestTools/gotestfmt/releases/tag/v${version}";
     license = licenses.unlicense;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/kubernetes-code-generator/default.nix b/pkgs/development/tools/kubernetes-code-generator/default.nix
index 69ffeaf8db31..88b7996fb553 100644
--- a/pkgs/development/tools/kubernetes-code-generator/default.nix
+++ b/pkgs/development/tools/kubernetes-code-generator/default.nix
@@ -20,6 +20,6 @@ buildGoModule rec {
     changelog = "https://github.com/kubernetes/code-generator/releases/tag/v${version}";
     description = "Kubernetes code generation";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/parsing/nex/default.nix b/pkgs/development/tools/parsing/nex/default.nix
index 6a3415660878..46506a7e8aa9 100644
--- a/pkgs/development/tools/parsing/nex/default.nix
+++ b/pkgs/development/tools/parsing/nex/default.nix
@@ -32,6 +32,6 @@ buildGoModule rec {
     mainProgram = "nex";
     homepage = "https://github.com/blynn/nex";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
index e81a7294e0cc..25c23cd041bf 100644
--- a/pkgs/development/web/publii/default.nix
+++ b/pkgs/development/web/publii/default.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     homepage = "https://getpublii.com";
     changelog = "https://github.com/getpublii/publii/releases/tag/v${version}";
     license = licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ urandom sebtm ];
+    maintainers = with lib.maintainers; [ sebtm ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/servers/imaginary/default.nix b/pkgs/servers/imaginary/default.nix
index 4632647ed93e..10cc84dab9b0 100644
--- a/pkgs/servers/imaginary/default.nix
+++ b/pkgs/servers/imaginary/default.nix
@@ -46,7 +46,7 @@ buildGoModule rec {
     changelog = "https://github.com/h2non/${pname}/releases/tag/v${version}";
     description = "Fast, simple, scalable, Docker-ready HTTP microservice for high-level image processing";
     license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda urandom ];
+    maintainers = with maintainers; [ dotlambda ];
     mainProgram = "imaginary";
   };
 }
diff --git a/pkgs/servers/olaris/default.nix b/pkgs/servers/olaris/default.nix
index 1b50695ffd5b..5e36a4e7a321 100644
--- a/pkgs/servers/olaris/default.nix
+++ b/pkgs/servers/olaris/default.nix
@@ -56,6 +56,6 @@ buildGoModule rec {
     homepage = "https://gitlab.com/olaris/olaris-server";
     changelog = "https://gitlab.com/olaris/olaris-server/-/releases/v${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/web-apps/5etools/default.nix b/pkgs/servers/web-apps/5etools/default.nix
index 66a0f8dbc77d..4feac046f0a4 100644
--- a/pkgs/servers/web-apps/5etools/default.nix
+++ b/pkgs/servers/web-apps/5etools/default.nix
@@ -14,7 +14,7 @@ fetchFromGitHub rec {
     homepage = "https://5e.tools";
     changelog = "https://github.com/5etools-mirror-1/5etools-mirror-1.github.io/releases/tag/v${version}";
     license = [ licenses.mit ];
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     hydraPlatforms = []; # src tarball is 4.7G, unpackeed 4.8G, exceeds hydras output limit
   };
 }
diff --git a/pkgs/servers/web-apps/linx-server/default.nix b/pkgs/servers/web-apps/linx-server/default.nix
index dbd8c3f3d122..063d7ff7c7a6 100644
--- a/pkgs/servers/web-apps/linx-server/default.nix
+++ b/pkgs/servers/web-apps/linx-server/default.nix
@@ -28,6 +28,6 @@ buildGoModule rec {
     description = "Self-hosted file/code/media sharing website";
     homepage = "https://put.icu";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/tools/games/steamtinkerlaunch/default.nix b/pkgs/tools/games/steamtinkerlaunch/default.nix
index 42935ad6e393..6424b1b37e59 100644
--- a/pkgs/tools/games/steamtinkerlaunch/default.nix
+++ b/pkgs/tools/games/steamtinkerlaunch/default.nix
@@ -56,7 +56,7 @@ stdenvNoCC.mkDerivation {
     mainProgram = "steamtinkerlaunch";
     homepage = "https://github.com/sonic2kk/steamtinkerlaunch";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ urandom surfaceflinger ];
+    maintainers = with maintainers; [ surfaceflinger ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/tools/misc/otel-cli/default.nix b/pkgs/tools/misc/otel-cli/default.nix
index 09c248178244..31a6f4964083 100644
--- a/pkgs/tools/misc/otel-cli/default.nix
+++ b/pkgs/tools/misc/otel-cli/default.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
     description = "Command-line tool for sending OpenTelemetry traces";
     changelog = "https://github.com/equinix-labs/otel-cli/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with lib.maintainers; [ emattiza urandom ];
+    maintainers = with lib.maintainers; [ emattiza ];
     mainProgram = "otel-cli";
   };
 }
diff --git a/pkgs/tools/networking/ivpn/default.nix b/pkgs/tools/networking/ivpn/default.nix
index cdc3035e57a6..e22cf3c0a886 100644
--- a/pkgs/tools/networking/ivpn/default.nix
+++ b/pkgs/tools/networking/ivpn/default.nix
@@ -40,7 +40,7 @@ builtins.mapAttrs (pname: attrs: buildGoModule (attrs // rec {
     homepage = "https://www.ivpn.net/apps";
     changelog = "https://github.com/ivpn/desktop-app/releases/tag/v${version}";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ urandom ataraxiasjel ];
+    maintainers = with maintainers; [ ataraxiasjel ];
     mainProgram = "ivpn";
   };
 })) {
diff --git a/pkgs/tools/networking/popura/default.nix b/pkgs/tools/networking/popura/default.nix
index c7e5174452ad..33151b2301bd 100644
--- a/pkgs/tools/networking/popura/default.nix
+++ b/pkgs/tools/networking/popura/default.nix
@@ -27,7 +27,7 @@ buildGoModule rec {
     description = "Alternative Yggdrasil network client";
     homepage = "https://github.com/popura-network/popura";
     license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "yggdrasil";
   };
 }
diff --git a/pkgs/tools/security/argocd-vault-plugin/default.nix b/pkgs/tools/security/argocd-vault-plugin/default.nix
index 3219d0a74e2b..1b78bacab3c7 100644
--- a/pkgs/tools/security/argocd-vault-plugin/default.nix
+++ b/pkgs/tools/security/argocd-vault-plugin/default.nix
@@ -41,6 +41,6 @@ buildGoModule rec {
     description = "Argo CD plugin to retrieve secrets from Secret Management tools and inject them into Kubernetes secrets";
     mainProgram = "argocd-vault-plugin";
     license = licenses.asl20;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/tools/security/crowdsec/default.nix b/pkgs/tools/security/crowdsec/default.nix
index d53fbce80800..3749f4502cc1 100644
--- a/pkgs/tools/security/crowdsec/default.nix
+++ b/pkgs/tools/security/crowdsec/default.nix
@@ -64,6 +64,6 @@ buildGoModule rec {
       being shared among all users to further improve everyone's security.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ jk urandom ];
+    maintainers = with maintainers; [ jk ];
   };
 }
diff --git a/pkgs/tools/security/gotrue/default.nix b/pkgs/tools/security/gotrue/default.nix
index 6a9d77ba062a..1be01af6fc4d 100644
--- a/pkgs/tools/security/gotrue/default.nix
+++ b/pkgs/tools/security/gotrue/default.nix
@@ -28,6 +28,6 @@ buildGoModule rec {
     mainProgram = "gotrue";
     changelog = "https://github.com/netlify/gotrue/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/tools/security/gotrue/supabase.nix b/pkgs/tools/security/gotrue/supabase.nix
index eaaf5ca1793a..65f748e5cbfa 100644
--- a/pkgs/tools/security/gotrue/supabase.nix
+++ b/pkgs/tools/security/gotrue/supabase.nix
@@ -39,6 +39,6 @@ buildGoModule rec {
     mainProgram = "auth";
     changelog = "https://github.com/supabase/auth/releases/tag/v${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/tools/security/osv-scanner/default.nix b/pkgs/tools/security/osv-scanner/default.nix
index dc21cdf6501b..ab69db7f14bb 100644
--- a/pkgs/tools/security/osv-scanner/default.nix
+++ b/pkgs/tools/security/osv-scanner/default.nix
@@ -43,6 +43,6 @@ buildGoModule rec {
     homepage = "https://github.com/google/osv-scanner";
     changelog = "https://github.com/google/osv-scanner/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ stehessel urandom ];
+    maintainers = with maintainers; [ stehessel ];
   };
 }
diff --git a/pkgs/tools/system/jobber/default.nix b/pkgs/tools/system/jobber/default.nix
index e194e69c2cfc..d87e9ac40f31 100644
--- a/pkgs/tools/system/jobber/default.nix
+++ b/pkgs/tools/system/jobber/default.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
     changelog = "https://github.com/dshearer/jobber/releases/tag/v${version}";
     description = "Alternative to cron, with sophisticated status-reporting and error-handling";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "jobber";
   };
 }
diff --git a/pkgs/tools/virtualization/dockstarter/default.nix b/pkgs/tools/virtualization/dockstarter/default.nix
index 40c6858da6a8..d0cb30d4d8c7 100644
--- a/pkgs/tools/virtualization/dockstarter/default.nix
+++ b/pkgs/tools/virtualization/dockstarter/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     description = "Make it quick and easy to get up and running with Docker";
     homepage = "https://dockstarter.com";
     license = licenses.mit;
-    maintainers = with maintainers; [ urandom ];
+    maintainers = [ ];
     mainProgram = "ds";
   };
 }
