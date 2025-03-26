From: "thefeiter" <git@marvinfeiter.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: switch from using umask to install -m
Date: Wed, 26 Mar 2025 16:16:54 +0000
Message-ID: <393418.patch.603713d5a395@nixpkgs.nixlore.dev>
In-Reply-To: <393418@nixpkgs.nixlore.dev>
References: <393418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393418/commits/603713d5a3950606fc05c74655e8154f6215f0e6
X-GitHub-Login: thefeiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/matrix/mautrix-telegram.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-telegram.nix b/nixos/modules/services/matrix/mautrix-telegram.nix
index f3adbc26ab58..eb8adfb6edb4 100644
--- a/nixos/modules/services/matrix/mautrix-telegram.nix
+++ b/nixos/modules/services/matrix/mautrix-telegram.nix
@@ -192,12 +192,9 @@ in
           # substitute the settings file by environment variables
           # in this case read from EnvironmentFile
           test -f '${settingsFile}' && rm -f '${settingsFile}'
-          old_umask=$(umask)
-          umask 0177
-          ${pkgs.envsubst}/bin/envsubst \
-            -o '${settingsFile}' \
+          install -m 600 <( ${pkgs.envsubst}/bin/envsubst \
             -i '${settingsFileUnsubstituted}'
-          umask $old_umask
+            ) '${settingsFile}'
 
           # generate the appservice's registration file if absent
           if [ ! -f '${registrationFile}' ]; then
@@ -207,18 +204,15 @@ in
               --registration='${registrationFile}'
           fi
 
-          old_umask=$(umask)
-          umask 0177
           # 1. Overwrite registration tokens in config
           #    is set, set it as the login shared secret value for the configured
           #    homeserver domain.
-          ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
+          install -m 600 <( ${pkgs.yq}/bin/yq -s '.[0].appservice.as_token = .[1].as_token
             | .[0].appservice.hs_token = .[1].hs_token
             | .[0]' \
-            '${settingsFile}' '${registrationFile}' > '${settingsFile}.tmp'
+            '${settingsFile}' '${registrationFile}'
+            ) '${settingsFile}.tmp'
           mv '${settingsFile}.tmp' '${settingsFile}'
-
-          umask $old_umask
         ''
         + lib.optionalString (pkgs.mautrix-telegram ? alembic) ''
           # run automatic database init and migration scripts
