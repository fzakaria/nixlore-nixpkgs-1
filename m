From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/suricata: add module to modules-list
Date: Sat, 23 Nov 2024 17:31:26 +0000
Message-ID: <358511.patch.760c88a62d68@nixpkgs.nixlore.dev>
In-Reply-To: <358511@nixpkgs.nixlore.dev>
References: <358511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358511/commits/760c88a62d68cdc7b8c7e8d6038acd8d32915aba
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f2de541dfd15c0ce2be09d255e4f0eaa3e32d1a4)
---
 nixos/modules/module-list.nix | 1 +
 nixos/tests/suricata.nix      | 5 -----
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a33faffab6f9..cac241d84c6c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1239,6 +1239,7 @@
   ./services/networking/sunshine.nix
   ./services/networking/supplicant.nix
   ./services/networking/supybot.nix
+  ./services/networking/suricata/default.nix
   ./services/networking/syncplay.nix
   ./services/networking/syncthing-relay.nix
   ./services/networking/syncthing.nix
diff --git a/nixos/tests/suricata.nix b/nixos/tests/suricata.nix
index e1cdd91aaaa2..9634f4af25a0 100644
--- a/nixos/tests/suricata.nix
+++ b/nixos/tests/suricata.nix
@@ -6,11 +6,6 @@ import ./make-test-python.nix (
 
     nodes = {
       ids = {
-        imports = [
-          ../modules/profiles/minimal.nix
-          ../modules/services/networking/suricata/default.nix
-        ];
-
         networking.interfaces.eth1 = {
           useDHCP = false;
           ipv4.addresses = [
