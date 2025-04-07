From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nebula: add reload support to module
Date: Mon, 07 Apr 2025 19:41:41 +0000
Message-ID: <396898.patch.e92b34322bda@nixpkgs.nixlore.dev>
In-Reply-To: <396898@nixpkgs.nixlore.dev>
References: <396898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396898/commits/e92b34322bdaf79ba3c8bb76ebc155afba42d1da
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 35d7fafb43b5..60ecfa47b5eb 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -36,6 +36,11 @@ in
                 default = true;
                 description = "Enable or disable this network.";
               };
+              enableReload = lib.mkOption {
+                type = lib.types.bool;
+                default = true;
+                description = "Reload nebula instance when configuration file changes (instead of restart)";
+              };
 
               package = lib.mkPackageOption pkgs "nebula" { };
 
@@ -243,6 +248,8 @@ in
             ];
             before = [ "sshd.service" ];
             wantedBy = [ "multi-user.target" ];
+            reload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+            reloadTriggers = lib.lists.optional netCfg.enableReload configFile;
             serviceConfig = {
               Type = "notify";
               Restart = "always";
