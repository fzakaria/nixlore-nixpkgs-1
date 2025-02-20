From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/plasma5: deprecate
Date: Thu, 20 Feb 2025 14:35:23 +0000
Message-ID: <383664.patch.e4293df17656@nixpkgs.nixlore.dev>
In-Reply-To: <383664@nixpkgs.nixlore.dev>
References: <383664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383664/commits/e4293df176566161f2f7a253100a050c7f1d259f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index c792fdaee282..2696992a78d7 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -168,6 +168,9 @@ in
   config = mkMerge [
     # Common Plasma dependencies
     (mkIf (cfg.enable || cfg.mobile.enable || cfg.bigscreen.enable) {
+      warnings = [
+        "Plasma 5 has been deprecated and will be removed in NixOS 25.11. Please migrate your configuration to Plasma 6."
+      ];
 
       security.wrappers = {
         kwin_wayland = {
