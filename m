From: "name_snrl" <Demogorgon-74@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/clight: disable autostart service
Date: Sat, 21 Oct 2023 22:42:21 +0000
Message-ID: <262624.patch.178cc6cd034e@nixpkgs.nixlore.dev>
In-Reply-To: <262624@nixpkgs.nixlore.dev>
References: <262624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262624/commits/178cc6cd034e43e34c36181f17870b3564da4b9c
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/clight.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
index 0f66e191fe28..62dd6cef746c 100644
--- a/nixos/modules/services/x11/clight.nix
+++ b/nixos/modules/services/x11/clight.nix
@@ -106,6 +106,8 @@ in {
       };
     };
 
+    systemd.user.services."app-clight@autostart".enable =
+      !lib.any (x: x == "/etc/xdg/autostart") config.environment.pathsToLink;
     systemd.user.services.clight = {
       after = [ "upower.service" "clightd.service" ];
       wants = [ "upower.service" "clightd.service" ];
