From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/53] nixos/services.owamp: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:53 +0000
Message-ID: <361256.patch.814a609e8139@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/814a609e8139ad65b90452b21d82be25369d8a29
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/owamp.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/owamp.nix b/nixos/modules/services/networking/owamp.nix
index da6b7b78042c..cc2b331d1ab0 100644
--- a/nixos/modules/services/networking/owamp.nix
+++ b/nixos/modules/services/networking/owamp.nix
@@ -4,9 +4,6 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.owamp;
 in
@@ -15,12 +12,12 @@ in
   ###### interface
 
   options = {
-    services.owamp.enable = mkEnableOption "OWAMP server";
+    services.owamp.enable = lib.mkEnableOption "OWAMP server";
   };
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     users.users.owamp = {
       group = "owamp";
       description = "Owamp daemon";
