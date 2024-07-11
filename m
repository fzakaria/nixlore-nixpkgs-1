From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] nixos/piped: update comments
Date: Thu, 11 Jul 2024 02:34:21 +0000
Message-ID: <326238.patch.8ba2e4d1e380@nixpkgs.nixlore.dev>
In-Reply-To: <326238@nixpkgs.nixlore.dev>
References: <326238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326238/commits/8ba2e4d1e3805016b91bde2126b5081c28cf7ff0
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/piped.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/piped.nix b/nixos/modules/services/web-apps/piped.nix
index 4692c30369ad..9ca2f8557b99 100644
--- a/nixos/modules/services/web-apps/piped.nix
+++ b/nixos/modules/services/web-apps/piped.nix
@@ -229,7 +229,7 @@ in {
 
       services.postgresql = lib.mkIf cfg.backend.database.createLocally {
         enable = true;
-        enableTCPIP = true; # Java can't talk postgres via UNIX sockets, wut?
+        enableTCPIP = true; # Java can't talk postgres via UNIX sockets...
         ensureDatabases = [ "piped-backend" ];
         ensureUsers = [
           {
@@ -256,9 +256,13 @@ in {
           WorkingDirectory = "%t/piped-backend"; # %t is the RuntimeDirectory root
           LoadCredential = ["databasePassword:${cfg.backend.database.passwordFile}"];
         };
-        environment = cfg.backend.settings; # TODO it reads env vars? That's news to me.
-        # TODO this should be in settings
-        # TODO we need to symlink the properties here
+        environment = cfg.backend.settings;
+        # We can't pass the DB connection password directly and must therefore
+        # put it into a transient config file instead. The WokringDirectory is
+        # under the RuntimeDirectory which itself is in RAM and dies with the
+        # service. This isn't optimal as credentials cann still be evicted into
+        # swap but the service itself does not make any effort to secure the
+        # password either.
         preStart = ''
           cat << EOF > config.properties
           hibernate.connection.url: jdbc:postgresql://${cfg.backend.database.host}:${toString cfg.backend.database.port}/${cfg.backend.database.database}
