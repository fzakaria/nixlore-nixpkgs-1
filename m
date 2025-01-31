From: "Tert0" <tert0byte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/{sway,swayfx}: fix pgrep commands to match wrapped swaylock
Date: Fri, 31 Jan 2025 13:12:35 +0000
Message-ID: <378270.patch.71ce1c341318@nixpkgs.nixlore.dev>
In-Reply-To: <378270@nixpkgs.nixlore.dev>
References: <378270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378270/commits/71ce1c341318bd839f0f5256d7f42621ab0e6aab
X-GitHub-Login: Tert0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sway.nix   | 6 +++---
 nixos/tests/swayfx.nix | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/sway.nix b/nixos/tests/sway.nix
index 13fa5dacbd92..75035c5b9f65 100644
--- a/nixos/tests/sway.nix
+++ b/nixos/tests/sway.nix
@@ -192,15 +192,15 @@ import ./make-test-python.nix (
         machine.screenshot("sway_exit")
 
         swaymsg("exec swaylock")
-        machine.wait_until_succeeds("pgrep -x swaylock")
+        machine.wait_until_succeeds("pgrep -xf swaylock")
         machine.sleep(3)
         machine.send_chars("${nodes.machine.config.users.users.alice.password}")
         machine.send_key("ret")
-        machine.wait_until_fails("pgrep -x swaylock")
+        machine.wait_until_fails("pgrep -xf swaylock")
 
         # Exit Sway and verify process exit status 0:
         swaymsg("exit", succeed=False)
-        machine.wait_until_fails("pgrep -x sway")
+        machine.wait_until_fails("pgrep -xf sway")
         machine.wait_for_file("/tmp/sway-exit-ok")
       '';
   }
diff --git a/nixos/tests/swayfx.nix b/nixos/tests/swayfx.nix
index ba8408e20460..7fa5c602f520 100644
--- a/nixos/tests/swayfx.nix
+++ b/nixos/tests/swayfx.nix
@@ -190,15 +190,15 @@ import ./make-test-python.nix (
         machine.screenshot("sway_exit")
 
         swaymsg("exec swaylock")
-        machine.wait_until_succeeds("pgrep -x swaylock")
+        machine.wait_until_succeeds("pgrep -xf swaylock")
         machine.sleep(3)
         machine.send_chars("${nodes.machine.users.users.alice.password}")
         machine.send_key("ret")
-        machine.wait_until_fails("pgrep -x swaylock")
+        machine.wait_until_fails("pgrep -xf swaylock")
 
         # Exit Sway and verify process exit status 0:
         swaymsg("exit", succeed=False)
-        machine.wait_until_fails("pgrep -x sway")
+        machine.wait_until_fails("pgrep -xf sway")
         machine.wait_for_file("/tmp/sway-exit-ok")
       '';
   }
