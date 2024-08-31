From: "ilmari-lauhakangas" <ilmari-lauhakangas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/soju: use message-store instead of deprecated log in config
Date: Sat, 31 Aug 2024 16:07:11 +0000
Message-ID: <338650.patch.930f82eaf3bc@nixpkgs.nixlore.dev>
In-Reply-To: <338650@nixpkgs.nixlore.dev>
References: <338650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338650/commits/930f82eaf3bc9263729a9bf874343ec6b4f94d3c
X-GitHub-Login: ilmari-lauhakangas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From message-store section in https://soju.im/doc/soju.1.html :
"(log is a deprecated alias for this directive.)"
---
 nixos/modules/services/networking/soju.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/soju.nix b/nixos/modules/services/networking/soju.nix
index 0f4969b930e4..808c708163b2 100644
--- a/nixos/modules/services/networking/soju.nix
+++ b/nixos/modules/services/networking/soju.nix
@@ -12,7 +12,7 @@ let
   tlsCfg = optionalString (cfg.tlsCertificate != null)
     "tls ${cfg.tlsCertificate} ${cfg.tlsCertificateKey}";
   logCfg = optionalString cfg.enableMessageLogging
-    "log fs ${stateDir}/logs";
+    "message-store fs ${stateDir}/logs";
 
   configFile = pkgs.writeText "soju.conf" ''
     ${listenCfg}
