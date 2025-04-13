From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixosTests.lomiri-clock-app: Optimise
Date: Sun, 13 Apr 2025 17:59:54 +0000
Message-ID: <398413.patch.ba197c6b45d5@nixpkgs.nixlore.dev>
In-Reply-To: <398413@nixpkgs.nixlore.dev>
References: <398413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398413/commits/ba197c6b45d5da835f7a282a8e2b3d3594f34804
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use wait_for_window to know when windows have opened
- Sleep before doing wait_for_test's
  This improved runtime speed on my laptop from 381.27s to 280.79s
- pgrep & pkill running processes with exact options, make sure apps are actually closed before continuing
- Add day names to OCR to improve results
- Lengthen sleep before OCR, so OfBorg aarch64-linux CI can pass
---
 nixos/tests/lomiri-clock-app.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/lomiri-clock-app.nix b/nixos/tests/lomiri-clock-app.nix
index 9db5cee49cf7..d9e3444f6b57 100644
--- a/nixos/tests/lomiri-clock-app.nix
+++ b/nixos/tests/lomiri-clock-app.nix
@@ -34,15 +34,25 @@
     machine.wait_for_x()
 
     with subtest("lomiri clock launches"):
-        machine.execute("lomiri-clock-app >&2 &")
-        machine.wait_for_text(r"(clock.ubports|City|Alarms)")
+        machine.succeed("lomiri-clock-app >&2 &")
+        machine.wait_for_window("clock.ubports")
+        # Optimise OCR
+        # OfBorg aarch64 CI is *incredibly slow*, hence the long duration
+        machine.sleep(60)
+        machine.wait_for_text(r"(Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday|City|Alarms)")
         machine.screenshot("lomiri-clock_open")
 
-    machine.succeed("pkill -f lomiri-clock-app")
+    machine.succeed("pgrep -afx lomiri-clock-app >&2")
+    machine.succeed("pkill -efx lomiri-clock-app >&2")
+    machine.wait_until_fails("pgrep -afx lomiri-clock-app >&2")
 
     with subtest("lomiri clock localisation works"):
         machine.execute("env LANG=de_DE.UTF-8 lomiri-clock-app >&2 &")
-        machine.wait_for_text(r"(Stadt|Weckzeiten)")
+        machine.wait_for_window("clock.ubports")
+        # Optimise OCR
+        # OfBorg aarch64 CI is *incredibly slow*, hence the long duration
+        machine.sleep(60)
+        machine.wait_for_text(r"(Montag|Dienstag|Mittwoch|Donnerstag|Freitag|Samstag|Sonntag|Stadt|Weckzeiten)")
         machine.screenshot("lomiri-clock_localised")
   '';
 }
