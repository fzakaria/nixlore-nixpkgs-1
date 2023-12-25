From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/jellyseerr.nix
Date: Mon, 25 Dec 2023 04:02:11 +0000
Message-ID: <276616.patch.6b2623231e82@nixpkgs.nixlore.dev>
In-Reply-To: <276616@nixpkgs.nixlore.dev>
References: <276616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276616/commits/6b2623231e823a2f25575b6fcee0b81e75bb658d
X-GitHub-Login: sielicki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: seth <getchoo@tuta.io>
---
 nixos/modules/services/misc/jellyseerr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
index 715cb0bffd86..9aab517e0493 100644
--- a/nixos/modules/services/misc/jellyseerr.nix
+++ b/nixos/modules/services/misc/jellyseerr.nix
@@ -35,7 +35,7 @@ in
         StateDirectory = "jellyseerr";
         WorkingDirectory = "${cfg.package}/libexec/jellyseerr/deps/jellyseerr";
         DynamicUser = true;
-        ExecStart = "${cfg.package}/bin/jellyseerr";
+        ExecStart = lib.getExe cfg.package;
         BindPaths = [ "/var/lib/jellyseerr/:${cfg.package}/libexec/jellyseerr/deps/jellyseerr/config/" ];
         Restart = "on-failure";
         ProtectHome = true;
