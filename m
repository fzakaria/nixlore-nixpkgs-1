From: "SaltyKitkat" <56984513+SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Declare removed option with `mkRemovedOptionModule`
Date: Wed, 13 Dec 2023 08:03:26 +0000
Message-ID: <273921.patch.679a417a7a0c@nixpkgs.nixlore.dev>
In-Reply-To: <273921@nixpkgs.nixlore.dev>
References: <273921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273921/commits/679a417a7a0c5df4a3206a19a0867adc0fa4099b
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/oomd.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
index 06dc48d07f89..2774edc42917 100644
--- a/nixos/modules/system/boot/systemd/oomd.nix
+++ b/nixos/modules/system/boot/systemd/oomd.nix
@@ -3,6 +3,10 @@
   cfg = config.systemd.oomd;
 
 in {
+  imports = [
+    (lib.mkRemovedOptionModule [ "systemd" "oomd" "enableUserServices" ] "Use systemd.oomd.enableUserSlices instead.")
+  ];
+
   options.systemd.oomd = {
     enable = lib.mkEnableOption (lib.mdDoc "the `systemd-oomd` OOM killer") // { default = true; };
 
