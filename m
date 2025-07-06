From: "provokateurin" <kate@provokateurin.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/searx: move network.target from wantedBy to after
Date: Sun, 06 Jul 2025 15:01:35 +0000
Message-ID: <422957.patch.1c875662366f@nixpkgs.nixlore.dev>
In-Reply-To: <422957@nixpkgs.nixlore.dev>
References: <422957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422957/commits/1c875662366f570eceb661f4754d950c0018081b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/commit/623664e84f3d3db8c32d65df4cab1a174edff71e this part was refactored,
however network.target does not make sense in wantedBy and must be part of after.

(cherry picked from commit bcc1b762e925983a707cc3276dd966f88fb02ba7)
---
 nixos/modules/services/networking/searx.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
index 242280137cd1..c2ca1d28cd54 100644
--- a/nixos/modules/services/networking/searx.nix
+++ b/nixos/modules/services/networking/searx.nix
@@ -252,12 +252,12 @@ in
 
     systemd.services.searx = mkIf (!cfg.runInUwsgi) {
       description = "Searx server, the meta search engine.";
-      wantedBy = [
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "searx-init.service" ];
+      after = [
+        "searx-init.service"
         "network.target"
-        "multi-user.target"
       ];
-      requires = [ "searx-init.service" ];
-      after = [ "searx-init.service" ];
       serviceConfig =
         {
           User = "searx";
