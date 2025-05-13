From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixosTests.lomiri-system-settings: Fix OCR
Date: Tue, 13 May 2025 14:01:20 +0000
Message-ID: <406759.patch.22c53f29b288@nixpkgs.nixlore.dev>
In-Reply-To: <406759@nixpkgs.nixlore.dev>
References: <406759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406759/commits/22c53f29b28869059ba614e5f452623067c97f33
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-system-settings.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-system-settings.nix b/nixos/tests/lomiri-system-settings.nix
index ab6dfe53630b..8018419f8863 100644
--- a/nixos/tests/lomiri-system-settings.nix
+++ b/nixos/tests/lomiri-system-settings.nix
@@ -109,7 +109,11 @@
       machine.wait_for_x()
 
       with subtest("lomiri system settings launches"):
-          machine.execute("lomiri-system-settings >&2 &")
+          machine.succeed("lomiri-system-settings >&2 &")
+          machine.wait_for_console_text("qml: Plugin about does not exist")
+          machine.sleep(10)
+          machine.send_key("alt-f10")
+          machine.sleep(5)
           machine.wait_for_text("System Settings")
           machine.screenshot("lss_open")
 
@@ -137,7 +141,11 @@
       machine.execute("pkill -f lomiri-system-settings")
 
       with subtest("lomiri system settings localisation works"):
-          machine.execute("env LANG=de_DE.UTF-8 lomiri-system-settings >&2 &")
+          machine.succeed("env LANG=de_DE.UTF-8 lomiri-system-settings >&2 &")
+          machine.wait_for_console_text("qml: Plugin about does not exist")
+          machine.sleep(10)
+          machine.send_key("alt-f10")
+          machine.sleep(5)
           machine.wait_for_text("Systemeinstellungen")
           machine.screenshot("lss_localised_open")
 
