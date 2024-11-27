From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.paperless: use 'database.createLocally'
Date: Wed, 27 Nov 2024 12:29:24 +0000
Message-ID: <359563.patch.bec086164a28@nixpkgs.nixlore.dev>
In-Reply-To: <359563@nixpkgs.nixlore.dev>
References: <359563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359563/commits/bec086164a2888b90ad4bb51bd112dd474cef670
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/paperless.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
index c89578066914..2a2a74eeb241 100644
--- a/nixos/tests/paperless.nix
+++ b/nixos/tests/paperless.nix
@@ -12,17 +12,8 @@ import ./make-test-python.nix ({ lib, ... }: {
     };
     postgres = { config, pkgs, ... }: {
       imports = [ self.simple ];
-      services.postgresql = {
-        enable = true;
-        ensureDatabases = [ "paperless" ];
-        ensureUsers = [
-          { name = config.services.paperless.user;
-            ensureDBOwnership = true;
-          }
-        ];
-      };
+      services.paperless.database.createLocally = true;
       services.paperless.settings = {
-        PAPERLESS_DBHOST = "/run/postgresql";
         PAPERLESS_OCR_LANGUAGE = "deu";
       };
     };
