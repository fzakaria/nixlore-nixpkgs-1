From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] nixos/piped: use $RUNTIME_DIRECTORY
Date: Thu, 11 Jul 2024 02:34:16 +0000
Message-ID: <326238.patch.66a8a99bf570@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/66a8a99bf570153422d3ff601ad9bc2d5cfafbac
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 82256fda9fb7..6f01a2411e00 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -278,10 +278,12 @@ in {
           Group = "piped-backend";
           DynamicUser = true;
           RuntimeDirectory = "piped-backend";
-          WorkingDirectory = "/run/piped-backend";
+          WorkingDirectory = "$RUNTIME_DIRECTORY";
           LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
         };
-        environment = cfg.backend.settings;
+        environment = cfg.backend.settings; # TODO it reads env vars? That's news to me.
+        # TODO this should be in settings
+        # TODO we need to symlink the properties here
         preStart = ''
           cat << EOF > config.properties
           hibernate.connection.url: jdbc:postgresql://${cfg.backend.database.host}:${toString cfg.backend.database.port}/${cfg.backend.database.database}
