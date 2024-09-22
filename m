From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/64] nixos/avahi-daemon: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:03 +0000
Message-ID: <343796.patch.4fd8709d9a36@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/4fd8709d9a3609548842001a70b8aa73682260a1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/avahi-daemon.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
index 72ccb910982c..a6c29d57852c 100644
--- a/nixos/modules/services/networking/avahi-daemon.nix
+++ b/nixos/modules/services/networking/avahi-daemon.nix
@@ -298,7 +298,10 @@ in
       wantedBy = [ "sockets.target" ];
     };
 
-    systemd.tmpfiles.rules = [ "d /run/avahi-daemon - avahi avahi -" ];
+    systemd.tmpfiles.settings."10-avahi-daemon"."/run/avahi-daemon".d = {
+      user = "avahi";
+      group = "avahi";
+    };
 
     systemd.services.avahi-daemon = {
       description = "Avahi mDNS/DNS-SD Stack";
