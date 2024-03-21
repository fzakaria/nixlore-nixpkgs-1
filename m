From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] cleanup the nixos module
Date: Thu, 21 Mar 2024 04:53:07 +0000
Message-ID: <297619.patch.f70d4f24c7f6@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/f70d4f24c7f6ba4bc276d1dbf12e8c4e1ec72bca
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/linkwarden.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index 38f71c49d36f..7626899e73b2 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -146,28 +146,16 @@ in
         PLAYWRIGHT_SKIP_VALIDATE_HOST_REQUIREMENTS = "true";
         PLAYWRIGHT_NODEJS_PATH = "${pkgs.nodejs}/bin/node";
         NIXPKGS_PLAYRIGHT_EXECUTABLE_PATH = "${pkgs.playwright-driver.browsers}/chromium-1091/chrome-linux/chrome";
-        # CRPATH = "${pkgs.chromium}/bin/chromium";
       } // cfg.settings // optionalAttrs cfg.database.createLocally database_information;
 
-      # preStart = ''
-      #   rm -f /var/lib/linkwarden/src/data
-      #   ln -s "${cfg.data_path}" /var/lib/linkwarden/src/data
-      # '';
-
-      # script = ''
-      #  echo "Starting linkwarden"
-      #   ${pkgs.yarn}/bin/yarn start
-      # '';
-
       serviceConfig = {
         DynamicUser = true;
         StateDirectory = "linkwarden";
         WorkingDirectory = "/var/lib/linkwarden";
         PrivateTmp = true;
-        EnvironmentFile = optional (cfg.settingsFile != null) cfg.settingsFile;
         ExecStartPre = linkwarden.preStartScript;
         ExecStart = linkwarden.startScript;
-      };
+      } // optionalAttrs (cfg.settingsFile != null) { EnvironmentFile = cfg.settingsFile; };
     };
     services.postgresql = mkIf cfg.database.createLocally {
       enable = true;
