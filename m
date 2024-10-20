From: "Jake Hillion" <jake@hillion.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resilio: set rslsync gid
Date: Sun, 20 Oct 2024 16:54:41 +0000
Message-ID: <350055.patch.ba01c8bab3dc@nixpkgs.nixlore.dev>
In-Reply-To: <350055@nixpkgs.nixlore.dev>
References: <350055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350055/commits/ba01c8bab3dc7832543f5e577c1832a78c26c8bf
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/resilio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/resilio.nix b/nixos/modules/services/networking/resilio.nix
index f9c682f168b7..cae788a6c018 100644
--- a/nixos/modules/services/networking/resilio.nix
+++ b/nixos/modules/services/networking/resilio.nix
@@ -272,7 +272,7 @@ in
       group           = "rslsync";
     };
 
-    users.groups.rslsync = {};
+    users.groups.rslsync.gid = config.ids.gids.rslsync;
 
     systemd.services.resilio = with pkgs; {
       description = "Resilio Sync Service";
