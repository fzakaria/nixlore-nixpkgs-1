From: "Andreas Fuchs" <asf@boinkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Make systemd-resolved's config file a reload trigger
Date: Wed, 08 Jan 2025 18:09:25 +0000
Message-ID: <372196.patch.ad55e1a1efc7@nixpkgs.nixlore.dev>
In-Reply-To: <372196@nixpkgs.nixlore.dev>
References: <372196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372196/commits/ad55e1a1efc768c1638a49e86072caca32270b32
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is documented to re-read its configuration file upon reload, so
we can simply reload it instead of restarting the whole daemon.
---
 nixos/modules/system/boot/resolved.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index f6d76d727aa9..44d13a6fdd98 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -193,7 +193,7 @@ in
       systemd.services.systemd-resolved = {
         wantedBy = [ "sysinit.target" ];
         aliases = [ "dbus-org.freedesktop.resolve1.service" ];
-        restartTriggers = [ config.environment.etc."systemd/resolved.conf".source ];
+        reloadTriggers = [ config.environment.etc."systemd/resolved.conf".source ];
         stopIfChanged = false;
       };
 
