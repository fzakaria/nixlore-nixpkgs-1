From: "Vivek Revankar" <vivek@master-hax.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/endlessh-go: allow overriding package
Date: Wed, 04 Sep 2024 07:51:17 +0000
Message-ID: <339459.patch.15b474ae0588@nixpkgs.nixlore.dev>
In-Reply-To: <339459@nixpkgs.nixlore.dev>
References: <339459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339459/commits/15b474ae05881eff78f0cbd166ac5be8c43a27ce
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allow overriding the endlessh-go package used in the service
---
 nixos/modules/services/security/endlessh-go.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/endlessh-go.nix b/nixos/modules/services/security/endlessh-go.nix
index 480bfc8cb9ef..1c5d2087f0b3 100644
--- a/nixos/modules/services/security/endlessh-go.nix
+++ b/nixos/modules/services/security/endlessh-go.nix
@@ -9,6 +9,8 @@ in
   options.services.endlessh-go = {
     enable = mkEnableOption "endlessh-go service";
 
+    package = mkPackageOption pkgs "endlessh-go" { };
+
     listenAddress = mkOption {
       type = types.str;
       default = "0.0.0.0";
@@ -86,7 +88,7 @@ in
         {
           Restart = "always";
           ExecStart = with cfg; concatStringsSep " " ([
-            "${pkgs.endlessh-go}/bin/endlessh-go"
+            (lib.getExe cfg.package)
             "-logtostderr"
             "-host=${listenAddress}"
             "-port=${toString port}"
