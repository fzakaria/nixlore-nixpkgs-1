From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bookstack: add package option
Date: Wed, 11 Dec 2024 20:21:05 +0000
Message-ID: <364347.patch.137d1f724899@nixpkgs.nixlore.dev>
In-Reply-To: <364347@nixpkgs.nixlore.dev>
References: <364347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364347/commits/137d1f724899961776f77c2f2f1b8f0ae49e0c97
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bookstack.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index d2c82697ce6a..696f486cd90a 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.bookstack;
-  bookstack = pkgs.bookstack.override {
+  bookstack = cfg.package.override {
     dataDir = cfg.dataDir;
   };
   db = cfg.database;
@@ -33,9 +33,10 @@ in {
   ];
 
   options.services.bookstack = {
-
     enable = mkEnableOption "BookStack";
 
+    package = mkPackageOption pkgs "bookstack" { };
+
     user = mkOption {
       default = "bookstack";
       description = "User bookstack runs as.";
