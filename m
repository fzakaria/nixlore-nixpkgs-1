From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests: fix bonding test
Date: Tue, 21 Jan 2025 10:44:56 +0000
Message-ID: <375496.patch.441c242855f2@nixpkgs.nixlore.dev>
In-Reply-To: <375496@nixpkgs.nixlore.dev>
References: <375496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375496/commits/441c242855f25f336822c7e9f10a366a98b43f02
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/networking/networkd-and-scripted.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index b7ed834f1f66..3f89df818281 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -238,6 +238,18 @@ let
                 }
               ];
             };
+
+            # virtio-net reports its speed and duplex as "unknown" by default,
+            # which confuses the 802.3ad logic. However, you can just tell it
+            # to pretend to have any link speed with ethtool, so do that.
+            systemd.services.fake-link-settings = {
+              path = [ pkgs.ethtool ];
+              script = ''
+                ethtool -s enp1s0 speed 1000 duplex full
+                ethtool -s enp2s0 speed 1000 duplex full
+              '';
+              wantedBy = [ "network.target" ];
+            };
           };
       in
       {
