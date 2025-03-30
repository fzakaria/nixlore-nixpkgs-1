From: "qvalentin" <valentin.theodor@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] nixos/spliit: add to modules list
Date: Sun, 30 Mar 2025 14:08:25 +0000
Message-ID: <394621.patch.41dfd1b64c8e@nixpkgs.nixlore.dev>
In-Reply-To: <394621@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621/commits/41dfd1b64c8e47dca776f4c5a4aa11519b394265
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              | 1 +
 nixos/modules/services/web-apps/spliit.nix | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7d79b5132253..95892406d360 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1725,6 +1725,7 @@
   ./services/web-apps/snipe-it.nix
   ./services/web-apps/snips-sh.nix
   ./services/web-apps/sogo.nix
+  ./services/web-apps/spliit.nix
   ./services/web-apps/sshwifty.nix
   ./services/web-apps/stash.nix
   ./services/web-apps/stirling-pdf.nix
diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
index bde323d5f72a..a5c64c77207a 100644
--- a/nixos/modules/services/web-apps/spliit.nix
+++ b/nixos/modules/services/web-apps/spliit.nix
@@ -10,10 +10,11 @@ in
 {
   meta = {
     maintainers = with lib.maintainers; [ qvalentin ];
+    doc = ./spliit.md;
   };
 
   options.services.spliit = with lib; {
-    enable = mkEnableOption (mdDoc "Spliit bill-splitting web application");
+    enable = mkEnableOption "Spliit bill-splitting web application";
     package = mkPackageOption pkgs "spliit" { };
 
     port = mkOption {
