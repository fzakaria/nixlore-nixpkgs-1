From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] lomiri.lomiri-system-settings: add online-accounts plugin
Date: Sat, 07 Sep 2024 22:01:42 +0000
Message-ID: <340391.patch.413c9bb636e4@nixpkgs.nixlore.dev>
In-Reply-To: <340391@nixpkgs.nixlore.dev>
References: <340391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340391/commits/413c9bb636e4173ca1f42fbc17054b5e6be8e3cc
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-system-settings.nix        | 30 ++++++++++++++++---
 .../lomiri-system-settings/wrapper.nix        | 22 ++++++++++----
 2 files changed, 42 insertions(+), 10 deletions(-)

diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
index 4b7975e26d56..a81ffa5a6c00 100644
--- a/nixos/tests/lomiri-system-settings.nix
+++ b/nixos/tests/lomiri-system-settings.nix
@@ -37,7 +37,7 @@
   testScript =
     let
       settingsPages = [
-        # Base pages
+        # Order == how they're shown in LSS
         {
           name = "wifi";
           type = "internal";
@@ -48,10 +48,10 @@
           type = "internal";
           element = "discoverable|None detected";
         }
-        # only text we can really look for with VPN is on a button, OCR on CI struggles with it
         {
           name = "vpn";
           type = "internal";
+          # only text we can really look for with VPN is on a button, OCR on CI struggles with it
           element = "Add|Manual|Configuration";
           skipOCR = true;
         }
@@ -75,6 +75,29 @@
           type = "internal";
           element = "Display language|External keyboard";
         }
+        {
+          name = "online-accounts";
+          type = "external";
+          element = "No accounts";
+          elementLocalised = "Keine Konten";
+          # Check that LOA within LSSOA is localised
+          #extraLocalised = ''
+          #  machine.succeed("xdotool mousemove 512 102 click 1")
+          #  machine.wait_for_text("Kennung")
+          #  machine.screenshot("lss_localised_page_online-accounts-plugin")
+          #
+          #  # Return focus
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #  machine.send_key("shift-tab")
+          #'';
+        }
         {
           name = "notification";
           type = "internal";
@@ -95,10 +118,9 @@
           type = "internal";
           element = "Time zone|Set the time and date";
         }
-
-        # External plugins
         {
           name = "security-privacy";
+          # No longer external, but elementLocalised check is currently bound to external plugins
           type = "external";
           element = "Locking|unlocking|permissions";
           elementLocalised = "Sperren|Entsperren|Berechtigungen";
diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
index 2a2112f5de3b..18b17c2d8c3c 100644
--- a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
+++ b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
@@ -4,12 +4,18 @@
   nixosTests,
   glib,
   lndir,
+  lomiri-system-settings-online-accounts,
   lomiri-system-settings-unwrapped,
   wrapGAppsHook3,
   wrapQtAppsHook,
-  plugins ? [ ],
+  plugins ? [ lomiri-system-settings-online-accounts ],
 }:
 
+let
+  pluginsAndTheirExtraPrefixes = lib.lists.foldl (
+    prefixes: plugin: prefixes ++ [ plugin ] ++ (plugin.passthru.extraSearchPrefixes or [ ])
+  ) [ ] plugins;
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lomiri-system-settings";
   inherit (lomiri-system-settings-unwrapped) version;
@@ -30,7 +36,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     glib # schema hook
     lomiri-system-settings-unwrapped
   ]
-  ++ plugins;
+  ++ pluginsAndTheirExtraPrefixes;
 
   installPhase = ''
     runHook preInstall
@@ -43,10 +49,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       lndir ${lomiri-system-settings-unwrapped}/$inheritedPath $out/$inheritedPath
     done
 
-    for mergedPath in lib/lomiri-system-settings share/lomiri-system-settings share/locale; do
-      mkdir -p $out/$mergedPath
-      for lssPart in ${lomiri-system-settings-unwrapped} ${lib.strings.concatStringsSep " " plugins}; do
-        lndir $lssPart/$mergedPath $out/$mergedPath
+    for mergedPath in lib/lomiri-system-settings share/lomiri-system-settings share/accounts share/locale share/lomiri-online-accounts; do
+      for lssPart in ${lomiri-system-settings-unwrapped} ${lib.strings.concatStringsSep " " pluginsAndTheirExtraPrefixes}; do
+        if [ -d $lssPart/$mergedPath ]; then
+          mkdir -p $out/$mergedPath
+          lndir $lssPart/$mergedPath $out/$mergedPath
+        fi
       done
     done
 
@@ -59,6 +67,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     qtWrapperArgs+=(
       "''${gappsWrapperArgs[@]}"
       --set NIX_LSS_PREFIX "$out"
+      --set NIX_LOA_PLUGIN_DIR_PREFIX "$out/share"
+      --set NIX_LOA_PRIVATE_MODULE_DIR_PREFIX "$out/lib"
     )
   '';
 
