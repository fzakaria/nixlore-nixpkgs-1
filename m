From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/53] nixos/services.vikunja: remove `with lib;`
Date: Tue, 27 Aug 2024 20:59:27 +0000
Message-ID: <337799.patch.ebb8931f5616@nixpkgs.nixlore.dev>
In-Reply-To: <337799@nixpkgs.nixlore.dev>
References: <337799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337799/commits/ebb8931f56169de03a21ece974b4abcc287a0689
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/vikunja.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/vikunja.nix b/nixos/modules/services/web-apps/vikunja.nix
index 4a6bae2d123a..d2e300fdfccc 100644
--- a/nixos/modules/services/web-apps/vikunja.nix
+++ b/nixos/modules/services/web-apps/vikunja.nix
@@ -4,9 +4,6 @@
   config,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.vikunja;
   format = pkgs.formats.yaml { };
@@ -16,7 +13,7 @@ let
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "vikunja" "setupNginx" ]
+    (lib.mkRemovedOptionModule [ "services" "vikunja" "setupNginx" ]
       "services.vikunja no longer supports the automatic set up of a nginx virtual host. Set up your own webserver config with a proxy pass to the vikunja service."
     )
   ];
