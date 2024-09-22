From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/64] nixos/waydroid: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:19:59 +0000
Message-ID: <343796.patch.949b37f041e7@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/949b37f041e7a6eac8492e1164605bb1d8cd22e0
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/waydroid.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
index ae4555f3a672..f1864e5ece99 100644
--- a/nixos/modules/virtualisation/waydroid.nix
+++ b/nixos/modules/virtualisation/waydroid.nix
@@ -62,9 +62,12 @@ in
       };
     };
 
-    systemd.tmpfiles.rules = [
-      "d /var/lib/misc 0755 root root -" # for dnsmasq.leases
-    ];
+    # for dnsmasq.leases
+    systemd.tmpfiles.settings."10-waydroid"."/var/lib/misc".d = {
+      user = "root";
+      group = "root";
+      mode = "0755";
+    };
 
     services.dbus.packages = with pkgs; [ waydroid ];
   };
