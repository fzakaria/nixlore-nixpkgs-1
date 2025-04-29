From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.logrotate: remove deprecated options
Date: Tue, 29 Apr 2025 00:41:17 +0000
Message-ID: <402692.patch.e05e9e175e45@nixpkgs.nixlore.dev>
In-Reply-To: <402692@nixpkgs.nixlore.dev>
References: <402692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402692/commits/e05e9e175e45b6116dcd124432ba7009a18ac19d
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/logrotate.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
index b85af47d0f28..b14be920c9f8 100644
--- a/nixos/modules/services/logging/logrotate.nix
+++ b/nixos/modules/services/logging/logrotate.nix
@@ -125,24 +125,6 @@ let
   )) "--mail=${pkgs.mailutils}/bin/mail";
 in
 {
-  imports = [
-    (lib.mkRemovedOptionModule [
-      "services"
-      "logrotate"
-      "config"
-    ] "Modify services.logrotate.settings.header instead")
-    (lib.mkRemovedOptionModule [
-      "services"
-      "logrotate"
-      "extraConfig"
-    ] "Modify services.logrotate.settings.header instead")
-    (lib.mkRemovedOptionModule [
-      "services"
-      "logrotate"
-      "paths"
-    ] "Add attributes to services.logrotate.settings instead")
-  ];
-
   options = {
     services.logrotate = {
       enable = lib.mkEnableOption "the logrotate systemd service" // {
