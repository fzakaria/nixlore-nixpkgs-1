From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.lomiri-calculator-app: Fix OCR
Date: Sat, 24 May 2025 20:46:53 +0000
Message-ID: <410621.patch.ef33ad56e88b@nixpkgs.nixlore.dev>
In-Reply-To: <410621@nixpkgs.nixlore.dev>
References: <410621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410621/commits/ef33ad56e88b192349ad8caed572314181dd3230
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cf3d7c55bac5e54bd6df9a27d5231fa8c30dadfd)
---
 nixos/tests/lomiri-calculator-app.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-calculator-app.nix b/nixos/tests/lomiri-calculator-app.nix
index 14d8073611f2..5eb26beef2bb 100644
--- a/nixos/tests/lomiri-calculator-app.nix
+++ b/nixos/tests/lomiri-calculator-app.nix
@@ -34,7 +34,11 @@
     machine.wait_for_x()
 
     with subtest("lomiri calculator launches"):
-        machine.execute("lomiri-calculator-app >&2 &")
+        machine.succeed("lomiri-calculator-app >&2 &")
+        machine.wait_for_console_text("Database upgraded to") # only on first run
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(5)
         machine.wait_for_text("Calculator")
         machine.screenshot("lomiri-calculator")
 
@@ -48,7 +52,11 @@
     machine.succeed("pkill -f lomiri-calculator-app")
 
     with subtest("lomiri calculator localisation works"):
-        machine.execute("env LANG=de_DE.UTF-8 lomiri-calculator-app >&2 &")
+        machine.succeed("env LANG=de_DE.UTF-8 lomiri-calculator-app >&2 &")
+        machine.wait_for_console_text("using main qml file from") # less precise, but the app doesn't exactly log a whole lot
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(5)
         machine.wait_for_text("Rechner")
         machine.screenshot("lomiri-calculator_localised")
 
