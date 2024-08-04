From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] tests/lomiri: Fix polkit agent test
Date: Sun, 04 Aug 2024 11:19:36 +0000
Message-ID: <332220.patch.06013bc2c7f5@nixpkgs.nixlore.dev>
In-Reply-To: <332220@nixpkgs.nixlore.dev>
References: <332220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332220/commits/06013bc2c7f5f2db739512a19af67dafa7f32309
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're starting to get stuck in OCR of the polkit pop-up.

Just assume that it shows up, send password, and expect the pkexec'd command to work.
---
 nixos/tests/lomiri.nix | 32 +++++++++-----------------------
 1 file changed, 9 insertions(+), 23 deletions(-)

diff --git a/nixos/tests/lomiri.nix b/nixos/tests/lomiri.nix
index 5236a5dafbe5..da9e1b74f91e 100644
--- a/nixos/tests/lomiri.nix
+++ b/nixos/tests/lomiri.nix
@@ -17,6 +17,8 @@ in {
 
     users.users.${user} = {
       inherit description password;
+      # polkit agent test
+      extraGroups = [ "wheel" ];
     };
 
     # To control mouse via scripting
@@ -74,24 +76,6 @@ in {
 
           inherit (alacritty) meta;
         })
-
-        # Polkit requests eventually time out.
-        # Keep triggering them until we signal detection success
-        (writeShellApplication {
-          name = "lpa-check";
-          text = ''
-            while [ ! -f /tmp/lpa-checked ]; do
-              pkexec echo a
-            done
-          '';
-        })
-        # Signal detection success
-        (writeShellApplication {
-          name = "lpa-signal";
-          text = ''
-            touch /tmp/lpa-checked
-          '';
-        })
       ];
     };
 
@@ -218,13 +202,15 @@ in {
 
         # Doing this here, since we need an in-session shell & separately starting a terminal again wastes time
         with subtest("polkit agent works"):
-            machine.send_chars("exec lpa-check\n")
-            machine.wait_for_text(r"(Elevated permissions|Login)")
+            machine.send_chars("pkexec touch /tmp/polkit-test\n")
+            # There's an authentication notification here that gains focus, but we struggle with OCRing it
+            # Just hope that it's up after a short wait
+            machine.sleep(10)
             machine.screenshot("polkit_agent")
-            machine.execute("lpa-signal")
+            machine.send_chars("${password}\n")
+            machine.wait_for_file("/tmp/polkit-test", 10)
 
-        # polkit test will quit terminal when agent request times out after OCR success
-        machine.wait_until_fails("pgrep -u ${user} -f lomiri-terminal-app")
+        machine.send_key("alt-f4")
 
     # We want the ability to launch applications
     with subtest("starter menu works"):
