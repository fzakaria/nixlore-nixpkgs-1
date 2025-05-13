From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixosTests.teleports: Fix OCR
Date: Tue, 13 May 2025 14:01:18 +0000
Message-ID: <406759.patch.6ffec69d6792@nixpkgs.nixlore.dev>
In-Reply-To: <406759@nixpkgs.nixlore.dev>
References: <406759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406759/commits/6ffec69d67926458d066eb0410388099897ed8bf
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/teleports.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/teleports.nix b/nixos/tests/teleports.nix
index a4293f954a45..613ad5a7fc84 100644
--- a/nixos/tests/teleports.nix
+++ b/nixos/tests/teleports.nix
@@ -34,14 +34,20 @@
     machine.wait_for_x()
 
     with subtest("teleports launches"):
-        machine.execute("teleports >&2 &")
+        machine.succeed("teleports >&2 &")
+        machine.wait_for_console_text("authorizationStateWaitPhoneNumber")
+        machine.send_key("alt-f10")
+        machine.sleep(2)
         machine.wait_for_text(r"(TELEports|Phone Number)")
         machine.screenshot("teleports_open")
 
     machine.succeed("pkill -f teleports")
 
     with subtest("teleports localisation works"):
-        machine.execute("env LANG=de_DE.UTF-8 teleports >&2 &")
+        machine.succeed("env LANG=de_DE.UTF-8 teleports >&2 &")
+        machine.wait_for_console_text("authorizationStateWaitPhoneNumber")
+        machine.send_key("alt-f10")
+        machine.sleep(2)
         machine.wait_for_text("Telefonnummer")
         machine.screenshot("teleports_localised")
   '';
