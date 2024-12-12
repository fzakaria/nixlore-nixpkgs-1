From: "Will Owens" <ghthor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tabby: add host option
Date: Thu, 12 Dec 2024 13:01:41 +0000
Message-ID: <364586.patch.822c245dbf7a@nixpkgs.nixlore.dev>
In-Reply-To: <364586@nixpkgs.nixlore.dev>
References: <364586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364586/commits/822c245dbf7ad1fb99c6177b02c8e37554ef2d75
X-GitHub-Login: ghthor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Listening host is now configurable with CLI flags.
---
 nixos/modules/services/misc/tabby.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tabby.nix b/nixos/modules/services/misc/tabby.nix
index 22f8ad600ce0..169d058d59b7 100644
--- a/nixos/modules/services/misc/tabby.nix
+++ b/nixos/modules/services/misc/tabby.nix
@@ -26,6 +26,14 @@ in
 
       package = lib.mkPackageOption pkgs "tabby" { };
 
+      host = lib.mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = ''
+          Specifies the hostname on which the tabby server HTTP interface listens.
+        '';
+      };
+
       port = lib.mkOption {
         type = types.port;
         default = 11029;
@@ -147,7 +155,7 @@ in
           serviceConfig = lib.mkMerge [
             serviceUser
             {
-              ExecStart = "${lib.getExe tabbyPackage} serve --model ${cfg.model} --port ${toString cfg.port} --device ${tabbyPackage.featureDevice}";
+              ExecStart = "${lib.getExe tabbyPackage} serve --model ${cfg.model} --host ${cfg.host} --port ${toString cfg.port} --device ${tabbyPackage.featureDevice}";
             }
           ];
         };
