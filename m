From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixosTests.lomiri-calculator-app: Optimise
Date: Sun, 13 Apr 2025 17:59:52 +0000
Message-ID: <398413.patch.4f107f7ee857@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413/commits/4f107f7ee857fc644a3f0a1531e5e9092efdd7f4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use wait_for_window to look for launched application
  This test is on X11, so we don't have to rely on OCR for this.
- Lengthen sleep before sending math question, so OfBorg aarch64-linux CI can pass
---
 nixos/tests/lomiri-calculator-app.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-calculator-app.nix b/nixos/tests/lomiri-calculator-app.nix
index 14d8073611f2..34e66d57953b 100644
--- a/nixos/tests/lomiri-calculator-app.nix
+++ b/nixos/tests/lomiri-calculator-app.nix
@@ -35,10 +35,15 @@
 
     with subtest("lomiri calculator launches"):
         machine.execute("lomiri-calculator-app >&2 &")
-        machine.wait_for_text("Calculator")
+        machine.wait_for_window("Calculator")
         machine.screenshot("lomiri-calculator")
 
     with subtest("lomiri calculator works"):
+        # Seems like on slower hardware, we might find it too quickly now, with the math library not being set up properly yet
+        # qml: [LOG]: Unable to calculate formula : "22*16", math.js: TypeError: Cannot call method 'evaluate' of null
+        # OfBorg aarch64 CI is *incredibly slow*, hence the long duration
+        machine.sleep(60)
+
         machine.send_key("tab") # Fix focus
 
         machine.send_chars("22*16\n")
@@ -49,7 +54,7 @@
 
     with subtest("lomiri calculator localisation works"):
         machine.execute("env LANG=de_DE.UTF-8 lomiri-calculator-app >&2 &")
-        machine.wait_for_text("Rechner")
+        machine.wait_for_window("Rechner")
         machine.screenshot("lomiri-calculator_localised")
 
     # History of previous run should have loaded
