From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] nixosTests.lomiri-calendar-app: Fix OCR
Date: Tue, 13 May 2025 14:01:13 +0000
Message-ID: <406759.patch.0e88d9381458@nixpkgs.nixlore.dev>
In-Reply-To: <406759@nixpkgs.nixlore.dev>
References: <406759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406759/commits/0e88d9381458845c99ebddec06635fde3d432fa2
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/lomiri-calendar-app.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/lomiri-calendar-app.nix b/nixos/tests/lomiri-calendar-app.nix
index 5530e9e36075..c42e0f96e52c 100644
--- a/nixos/tests/lomiri-calendar-app.nix
+++ b/nixos/tests/lomiri-calendar-app.nix
@@ -44,23 +44,33 @@
 
     with subtest("lomiri calendar launches"):
         machine.succeed("lomiri-calendar-app >&2 &")
-        machine.wait_for_text(r"(January|February|March|April|May|June|July|August|September|October|November|December)")
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(2)
+        # Default page is unbearably slow to OCR on, switch to another
+        machine.succeed("xdotool mousemove 580 50 click 1")
+        machine.sleep(2)
+        machine.wait_for_text(r"(January|February|March|April|May|June|July|August|September|October|November|December|Mon|Tue|Wed|Thu|Fri|Sat|Sun)")
         machine.screenshot("lomiri-calendar")
 
     with subtest("lomiri calendar works"):
         # Switch to Agenda tab, less busy
-        machine.succeed("xdotool mousemove 300 50 click 1")
+        machine.succeed("xdotool mousemove 380 50 click 1")
+        machine.sleep(2)
 
         # Still on main page
-        machine.succeed("xdotool mousemove 500 650 click 1")
+        machine.succeed("xdotool mousemove 500 720 click 1")
+        machine.sleep(2)
         machine.wait_for_text(r"(Date|Monday|Tuesday|Wednesday|Thursday|Friday|Saturday|Sunday|All day|Name|Details|More)")
         machine.screenshot("lomiri-calendar_newevent")
 
         # On New Event page
         machine.succeed("xdotool mousemove 500 230 click 1")
+        machine.sleep(2)
         machine.send_chars("foobar")
         machine.sleep(2) # make sure they're actually in there
-        machine.succeed("xdotool mousemove 780 40 click 1")
+        machine.succeed("xdotool mousemove 1000 40 click 1")
+        machine.sleep(2)
         machine.wait_for_text("Agenda")
         machine.screenshot("lomiri-calendar_eventadded")
 
@@ -73,6 +83,9 @@
 
     with subtest("lomiri calendar localisation works"):
         machine.succeed("env LANG=de_DE.UTF-8 lomiri-calendar-app >&2 &")
+        machine.sleep(10)
+        machine.send_key("alt-f10")
+        machine.sleep(2)
         machine.wait_for_text(r"(Montag|Dienstag|Mittwoch|Donnerstag|Freitag|Samstag|Sonntag)")
         machine.screenshot("lomiri-calendar_localised")
   '';
