From: "Marcel" <34819524+MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pgadmin: disable upgrade check
Date: Sun, 07 Jan 2024 02:01:59 +0000
Message-ID: <279274.patch.0be0d8a86012@nixpkgs.nixlore.dev>
In-Reply-To: <279274@nixpkgs.nixlore.dev>
References: <279274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279274/commits/0be0d8a860120de3d78400e6e358535a60817a70
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/pgadmin.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
index 5eaa911e37f1..3d820db59f4c 100644
--- a/nixos/modules/services/admin/pgadmin.nix
+++ b/nixos/modules/services/admin/pgadmin.nix
@@ -117,6 +117,7 @@ in
     services.pgadmin.settings = {
       DEFAULT_SERVER_PORT = cfg.port;
       SERVER_MODE = true;
+      UPGRADE_CHECK_ENABLED = false;
     } // (optionalAttrs cfg.openFirewall {
       DEFAULT_SERVER = mkDefault "::";
     }) // (optionalAttrs cfg.emailServer.enable {
