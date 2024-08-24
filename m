From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/lomiri: Add bluetooth indicator
Date: Sat, 24 Aug 2024 09:22:00 +0000
Message-ID: <336982.patch.132b5ce9d31e@nixpkgs.nixlore.dev>
In-Reply-To: <336982@nixpkgs.nixlore.dev>
References: <336982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336982/commits/132b5ce9d31ea6c30a9573fa879fa72d444191d1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/lomiri.nix | 6 ++++++
 nixos/tests/lomiri.nix                             | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/lomiri.nix b/nixos/modules/services/desktop-managers/lomiri.nix
index 151bdc42c725..a8b17d274060 100644
--- a/nixos/modules/services/desktop-managers/lomiri.nix
+++ b/nixos/modules/services/desktop-managers/lomiri.nix
@@ -50,6 +50,10 @@ in {
       };
     };
 
+    hardware = {
+      bluetooth.enable = lib.mkDefault true;
+    };
+
     networking.networkmanager.enable = lib.mkDefault true;
 
     systemd.packages = with pkgs.lomiri; [
@@ -87,6 +91,8 @@ in {
         ayatana-indicator-messages
         ayatana-indicator-power
         ayatana-indicator-session
+      ] ++ lib.optionals config.hardware.bluetooth.enable [
+        ayatana-indicator-bluetooth
       ] ++ lib.optionals (config.hardware.pulseaudio.enable || config.services.pipewire.pulse.enable) [
         ayatana-indicator-sound
       ]) ++ (with pkgs.lomiri; [
diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 328d9656b5f5..b146cba93fe6 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -654,6 +654,7 @@ in
               machine.send_key("left")
               machine.send_key("left")
               machine.send_key("left")
+              machine.send_key("left")
               # Notifications are usually empty, nothing to check there
 
               with subtest("ayatana indicator display works"):
@@ -661,6 +662,11 @@ in
                   wait_for_text("Lock")
                   machine.screenshot("indicators_display")
 
+              with subtest("ayatana indicator bluetooth works"):
+                  machine.send_key("right")
+                  wait_for_text("Bluetooth settings")
+                  machine.screenshot("indicators_bluetooth")
+
               with subtest("lomiri indicator network works"):
                   machine.send_key("right")
                   wait_for_text(r"(Flight|Wi-Fi)")
