From: "hlad" <hladma@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/errbot: add services.errbot.instances.<name>.package option
Date: Fri, 19 Jul 2024 07:52:58 +0000
Message-ID: <328372.patch.3c4cbfda16e9@nixpkgs.nixlore.dev>
In-Reply-To: <328372@nixpkgs.nixlore.dev>
References: <328372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328372/commits/3c4cbfda16e9c924862733cb8a67e15d12341f9f
X-GitHub-Login: hlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/errbot.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/errbot.nix b/nixos/modules/services/misc/errbot.nix
index d9f52af7fe72..a4c39609a776 100644
--- a/nixos/modules/services/misc/errbot.nix
+++ b/nixos/modules/services/misc/errbot.nix
@@ -38,6 +38,8 @@ in
       type = lib.types.attrsOf (
         lib.types.submodule {
           options = {
+            package = lib.mkPackageOption pkgs "errbot" { };
+
             dataDir = lib.mkOption {
               type = lib.types.nullOr lib.types.path;
               default = null;
@@ -107,7 +109,7 @@ in
           serviceConfig = {
             User = "errbot";
             Restart = "on-failure";
-            ExecStart = "${pkgs.errbot}/bin/errbot -c ${mkConfigDir instanceCfg dataDir}/config.py";
+            ExecStart = "${instanceCfg.errbot}/bin/errbot -c ${mkConfigDir instanceCfg dataDir}/config.py";
             PermissionsStartOnly = true;
           };
         }
