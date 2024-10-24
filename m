From: "aftix" <aftix@aftix.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/freshrss: fix freshrss cli flag names in the systemd service
Date: Thu, 24 Oct 2024 05:56:57 +0000
Message-ID: <350857.patch.5a7badbade59@nixpkgs.nixlore.dev>
In-Reply-To: <350857@nixpkgs.nixlore.dev>
References: <350857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350857/commits/5a7badbade5939de9390b30997dfe488310af121
X-GitHub-Login: aftix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The flags for cli parameters were changed from using '-' to '_' between
words, except for the `--db-*` flags, for the cli tools. The module was using
the FreshRSS cli scripts for the systemd service setting up the FreshRSS configuration,
so the freshrss-config service was failing. See https://github.com/FreshRSS/FreshRSS/pull/6028 .
---
 nixos/modules/services/web-apps/freshrss.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/freshrss.nix b/nixos/modules/services/web-apps/freshrss.nix
index 9622913feca0..8150f20c2a47 100644
--- a/nixos/modules/services/web-apps/freshrss.nix
+++ b/nixos/modules/services/web-apps/freshrss.nix
@@ -269,9 +269,9 @@ in
         let
           settingsFlags = concatStringsSep " \\\n    "
             (mapAttrsToList (k: v: "${k} ${toString v}") {
-              "--default-user" = ''"${cfg.defaultUser}"'';
-              "--auth-type" = ''"${cfg.authType}"'';
-              "--base-url" = ''"${cfg.baseUrl}"'';
+              "--default_user" = ''"${cfg.defaultUser}"'';
+              "--auth_type" = ''"${cfg.authType}"'';
+              "--base_url" = ''"${cfg.baseUrl}"'';
               "--language" = ''"${cfg.language}"'';
               "--db-type" = ''"${cfg.database.type}"'';
               # The following attributes are optional depending on the type of
