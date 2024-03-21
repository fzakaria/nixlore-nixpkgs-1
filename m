From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] fix build issue with ci
Date: Thu, 21 Mar 2024 04:53:04 +0000
Message-ID: <297619.patch.ae4cbe40b818@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/ae4cbe40b818c655ca1e0378e784af0215c03e83
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/linkwarden.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index 659a7272309f..38f71c49d36f 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -59,7 +59,7 @@ in
       createLocally = mkOption {
         type = types.bool;
         default = true;
-        description = lib.mdDoc "Create the database and database user locally.";
+        description = "Create the database and database user locally.";
       };
     };
     secret = mkOption {
@@ -75,13 +75,13 @@ in
     settings = mkOption {
       type = types.attrs;
       default = { };
-      description = lib.mdDoc "Environment variables to pass to linkwarden. See [documentation](https://docs.linkwarden.app/self-hosting/environment-variables)";
+      description = "Environment variables to pass to linkwarden. See [documentation](https://docs.linkwarden.app/self-hosting/environment-variables)";
     };
     settingsFile = mkOption {
       type = types.nullOr types.path;
       default = null;
       example = "/run/secrets/linkwarden.env";
-      description = lib.mdDoc ''
+      description = ''
         Environment variables to pass to linkwarden. Use this to pass secrets and other sensitive data. See [documentation](https://docs.linkwarden.app/self-hosting/environment-variables)
       '';
     };
