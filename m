From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixosTests.lomiri-gallery-app: Remove format extension check
Date: Mon, 09 Jun 2025 11:41:43 +0000
Message-ID: <415279.patch.760fbbce3a83@nixpkgs.nixlore.dev>
In-Reply-To: <415279@nixpkgs.nixlore.dev>
References: <415279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415279/commits/760fbbce3a83d45aad9cec4c2a0366c3cb7fde06
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test already makes sure that the to-be-tested format is the only one that gets installed,
and OfBorg seems to get stuck on these sonmetimes. Just remove it.

(cherry picked from commit 23274a2a2a121419d6d2ab9e7f50fb28bd724dac)
---
 nixos/tests/lomiri-gallery-app.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/lomiri-gallery-app.nix b/nixos/tests/lomiri-gallery-app.nix
index 104c6e51c03e..b4e9c0bcfd7e 100644
--- a/nixos/tests/lomiri-gallery-app.nix
+++ b/nixos/tests/lomiri-gallery-app.nix
@@ -127,9 +127,9 @@ let
                       if buttonIsOffset then "900" else "940"
                     } 50 click 1") # open media information
                     machine.sleep(2)
-                    machine.wait_for_text("${format}") # make sure we're looking at the right file
                     machine.screenshot("lomiri-gallery_${format}_info")
                     machine.send_key("esc")
+                    machine.sleep(2)
                     machine.wait_for_text("${imageLabel}") # make sure media shows fine
               ''
           );
@@ -238,9 +238,9 @@ in
       with subtest("lomiri gallery handles mp4"):
           machine.succeed("xdotool mousemove 935 40 click 1") # open media information
           machine.sleep(2)
-          machine.wait_for_text("MP4") # make sure we're looking at the right file
           machine.screenshot("lomiri-gallery_mp4_info")
           machine.send_key("esc")
+          machine.sleep(2)
 
           machine.wait_for_text("${imageLabel}") # make sure thumbnail processing worked
 
