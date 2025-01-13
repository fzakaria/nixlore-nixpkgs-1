From: "Coonce" <1077480+coonce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert to original config directory (/var/lib/jellyseerr)
Date: Mon, 13 Jan 2025 19:39:25 +0000
Message-ID: <373533.patch.043f59bdaea0@nixpkgs.nixlore.dev>
In-Reply-To: <373533@nixpkgs.nixlore.dev>
References: <373533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373533/commits/043f59bdaea04cd77d90aa1107b9609265eae4c4
X-GitHub-Login: coonce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent change moved default config directory to `/var/lib/jellyseerr/config`. This sets it back to `/var/lib/jellyseerr`.

Issue #372423
---
 nixos/modules/services/misc/jellyseerr.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/jellyseerr.nix b/nixos/modules/services/misc/jellyseerr.nix
index c500cc8b3a62..0405376b014f 100644
--- a/nixos/modules/services/misc/jellyseerr.nix
+++ b/nixos/modules/services/misc/jellyseerr.nix
@@ -23,7 +23,7 @@ in
 
     configDir = lib.mkOption {
       type = lib.types.path;
-      default = "/var/lib/jellyseerr/config";
+      default = "/var/lib/jellyseerr";
       description = "Config data directory";
     };
   };
