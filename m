From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: add missing sourceProvenance
Date: Fri, 08 Nov 2024 03:18:57 +0000
Message-ID: <354383.patch.1f481ed5c741@nixpkgs.nixlore.dev>
In-Reply-To: <354383@nixpkgs.nixlore.dev>
References: <354383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354383/commits/1f481ed5c741d3eef50e6bfa979d78498d6a68f0
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add binaryNativeCode to sourceProvenance
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix         | 1 +
 pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix         | 1 +
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix         | 1 +
 pkgs/applications/audio/pianoteq/default.nix                     | 1 +
 pkgs/applications/editors/android-studio/common.nix              | 1 +
 .../editors/vscode/extensions/ms-vscode.cpptools/default.nix     | 1 +
 pkgs/by-name/ba/banana-accounting/package.nix                    | 1 +
 pkgs/by-name/cl/clonehero/package.nix                            | 1 +
 pkgs/by-name/co/computecpp-unwrapped/package.nix                 | 1 +
 pkgs/by-name/de/dell-command-configure/package.nix               | 1 +
 pkgs/by-name/er/erlang-language-platform/package.nix             | 1 +
 pkgs/by-name/ev/everspace/package.nix                            | 1 +
 pkgs/by-name/in/intel-ocl/package.nix                            | 1 +
 pkgs/by-name/in/intune-portal/package.nix                        | 1 +
 pkgs/by-name/pl/planetary_annihilation/package.nix               | 1 +
 pkgs/by-name/st/starpls-bin/package.nix                          | 1 +
 pkgs/by-name/te/terra-station/package.nix                        | 1 +
 pkgs/by-name/uh/uhk-agent/package.nix                            | 1 +
 pkgs/by-name/wo/worldofgoo/package.nix                           | 1 +
 pkgs/by-name/ya/yarg/package.nix                                 | 1 +
 pkgs/development/tools/replay-io/default.nix                     | 1 +
 pkgs/games/dwarf-fortress/game.nix                               | 1 +
 pkgs/games/oilrush/default.nix                                   | 1 +
 23 files changed, 23 insertions(+)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
index 2bc9a28b961f..e1bb11e8eabe 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
@@ -70,5 +70,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ bfortz michalrus mrVanDalo ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index efbeb091e210..1c94371b2b48 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -116,5 +116,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ bfortz michalrus mrVanDalo ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 2c5911cfda0e..eeb2fffe8f38 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -131,5 +131,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ bfortz michalrus mrVanDalo ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
index 13b179331215..91885898b7d6 100644
--- a/pkgs/applications/audio/pianoteq/default.nix
+++ b/pkgs/applications/audio/pianoteq/default.nix
@@ -103,6 +103,7 @@ let
         inherit mainProgram;
         platforms = [ "x86_64-linux" "aarch64-linux" ];
         maintainers = with maintainers; [ mausch ners ];
+        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
       };
     };
 
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 04887dd80868..33c9bd77aef1 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -294,6 +294,7 @@ let
         dev = stable;
       }."${channel}";
       mainProgram = pname;
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     };
   }
   ''
diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
index e652e80fb068..90aabc32d73f 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
@@ -129,5 +129,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
       "x86_64-linux"
       "aarch64-linux"
     ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/ba/banana-accounting/package.nix b/pkgs/by-name/ba/banana-accounting/package.nix
index cd00995f13d9..b1d8d45bccdc 100644
--- a/pkgs/by-name/ba/banana-accounting/package.nix
+++ b/pkgs/by-name/ba/banana-accounting/package.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ jacg ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index 7af6a21199f2..d7dcdee911e7 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -119,5 +119,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.unfree;
     maintainers = with maintainers; [ kira-bruneau syboxez ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/co/computecpp-unwrapped/package.nix b/pkgs/by-name/co/computecpp-unwrapped/package.nix
index d6835ba05f78..4572820336d1 100644
--- a/pkgs/by-name/co/computecpp-unwrapped/package.nix
+++ b/pkgs/by-name/co/computecpp-unwrapped/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ davidtwco ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/de/dell-command-configure/package.nix b/pkgs/by-name/de/dell-command-configure/package.nix
index c69bc0d63f90..b22fd6746a9b 100644
--- a/pkgs/by-name/de/dell-command-configure/package.nix
+++ b/pkgs/by-name/de/dell-command-configure/package.nix
@@ -107,5 +107,6 @@ in stdenv.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ ryangibb ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/er/erlang-language-platform/package.nix b/pkgs/by-name/er/erlang-language-platform/package.nix
index 33a8f8a7d1be..533ca17ee677 100644
--- a/pkgs/by-name/er/erlang-language-platform/package.nix
+++ b/pkgs/by-name/er/erlang-language-platform/package.nix
@@ -51,5 +51,6 @@ stdenv.mkDerivation rec {
       "x86_64-darwin"
     ];
     maintainers = with lib.maintainers; [ offsetcyan ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index 3d5ddad7b8c6..482ebfa98a76 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -114,5 +114,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [ jtrees ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/in/intel-ocl/package.nix b/pkgs/by-name/in/intel-ocl/package.nix
index ad5699ab2f55..1732fd76a735 100644
--- a/pkgs/by-name/in/intel-ocl/package.nix
+++ b/pkgs/by-name/in/intel-ocl/package.nix
@@ -74,5 +74,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = [ ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index 0e4d2947643b..dbd3e3393529 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -109,5 +109,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ rhysmdnz ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/pl/planetary_annihilation/package.nix b/pkgs/by-name/pl/planetary_annihilation/package.nix
index 23cd996dfcf1..fc94f80aa537 100644
--- a/pkgs/by-name/pl/planetary_annihilation/package.nix
+++ b/pkgs/by-name/pl/planetary_annihilation/package.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     platforms = platforms.linux;
     maintainers = [ maintainers.domenkozar ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/st/starpls-bin/package.nix b/pkgs/by-name/st/starpls-bin/package.nix
index a41e194615c0..98ae3ffa31c5 100644
--- a/pkgs/by-name/st/starpls-bin/package.nix
+++ b/pkgs/by-name/st/starpls-bin/package.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [ "aarch64-darwin" "x86_64-linux" ];
     maintainers = with maintainers; [ aaronjheng ];
     mainProgram = "starpls";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
diff --git a/pkgs/by-name/te/terra-station/package.nix b/pkgs/by-name/te/terra-station/package.nix
index f5365f29b2f1..582949edc2db 100644
--- a/pkgs/by-name/te/terra-station/package.nix
+++ b/pkgs/by-name/te/terra-station/package.nix
@@ -72,5 +72,6 @@ stdenv.mkDerivation rec {
     maintainers = [ maintainers.peterwilli ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "terra-station";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/uh/uhk-agent/package.nix b/pkgs/by-name/uh/uhk-agent/package.nix
index d2a4078a8957..8e32d33660ab 100644
--- a/pkgs/by-name/uh/uhk-agent/package.nix
+++ b/pkgs/by-name/uh/uhk-agent/package.nix
@@ -74,5 +74,6 @@ stdenvNoCC.mkDerivation {
     license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [ ngiger nickcao ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/wo/worldofgoo/package.nix b/pkgs/by-name/wo/worldofgoo/package.nix
index 16d3e67e892c..963d9ab1d288 100644
--- a/pkgs/by-name/wo/worldofgoo/package.nix
+++ b/pkgs/by-name/wo/worldofgoo/package.nix
@@ -70,5 +70,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "i686-linux" "x86_64-linux" ];
     maintainers = with maintainers; [ jcumming ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 8bf3447b9ac5..0dae3b9aa5ba 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -122,5 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.lgpl3Plus;
     maintainers = with maintainers; [ kira-bruneau ];
     platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 })
diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index 4f65c853da4a..274ddd98efe1 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -141,6 +141,7 @@ in rec {
       license = lib.licenses.bsd3;
       maintainers = with maintainers; [ phryneas ];
       platforms = [ "x86_64-linux" ];
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     };
   };
 }
diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
index 820b6def9d17..40a84886d847 100644
--- a/pkgs/games/dwarf-fortress/game.nix
+++ b/pkgs/games/dwarf-fortress/game.nix
@@ -168,5 +168,6 @@ stdenv.mkDerivation {
     license = licenses.unfreeRedistributable;
     platforms = attrNames platforms;
     maintainers = with maintainers; [ a1russell robbinch roconnor abbradar numinit shazow ncfavier ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 }
diff --git a/pkgs/games/oilrush/default.nix b/pkgs/games/oilrush/default.nix
index d3a66ea95fb8..62daeda24b4a 100644
--- a/pkgs/games/oilrush/default.nix
+++ b/pkgs/games/oilrush/default.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation {
     #maintainers = with lib.maintainers; [ astsmtl ];
     platforms = lib.platforms.linux;
     hydraPlatforms = [];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
   };
 
 }
