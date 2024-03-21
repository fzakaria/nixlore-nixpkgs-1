From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] fix for secret file
Date: Thu, 21 Mar 2024 04:53:10 +0000
Message-ID: <297619.patch.f739886a8857@nixpkgs.nixlore.dev>
In-Reply-To: <297619@nixpkgs.nixlore.dev>
References: <297619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297619/commits/f739886a8857da8ada85c8b35c3d7df5efb04d0b
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/linkwarden.nix | 2 +-
 nixos/tests/linkwarden.nix                     | 5 ++++-
 pkgs/by-name/li/linkwarden/package.nix         | 2 +-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
index 7a7300b2c4b7..486780c272e2 100644
--- a/nixos/modules/services/web-apps/linkwarden.nix
+++ b/nixos/modules/services/web-apps/linkwarden.nix
@@ -24,7 +24,7 @@ let
 
   linkwarden = cfg.package.withUserConfiguration {
     secret = cfg.secret;
-    # secretFile = cfg.secretFile;
+    secretFile = cfg.secretFile;
     authUrl = "https://${cfg.domain}/api/v1/auth";
     databaseURI = database_information.DATABASE_URL;
     dataStoragePath = cfg.data_path;
diff --git a/nixos/tests/linkwarden.nix b/nixos/tests/linkwarden.nix
index 70b15cfb7bbc..cbb6281fb73d 100644
--- a/nixos/tests/linkwarden.nix
+++ b/nixos/tests/linkwarden.nix
@@ -13,7 +13,10 @@ import ./make-test-python.nix (
         services.linkwarden = {
           enable = true;
           nginx = { };
-          secret = "secret";
+          secretFile = pkgs.writeTextFile {
+            name = "secret";
+            text = "secret";
+          };
           domain = "linkwarden.nix";
         };
         networking.extraHosts = ''
diff --git a/pkgs/by-name/li/linkwarden/package.nix b/pkgs/by-name/li/linkwarden/package.nix
index 0291d58716c8..51bba7e3abd0 100644
--- a/pkgs/by-name/li/linkwarden/package.nix
+++ b/pkgs/by-name/li/linkwarden/package.nix
@@ -94,7 +94,7 @@ let
         '';
         preStart =
           let
-            localSecret = if secret != null then secret else ''cat ${secretFile}'';
+            localSecret = if secret != null then secret else ''$(cat ${lib.escapeShellArg secretFile})'';
           in
           runCommand "${pname}-${version}-wrapped" { meta = placeholder "meta"; } ''
             ${commonEnvironment}
