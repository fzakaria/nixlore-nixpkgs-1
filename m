From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.tarsnap: fix escapeSystemdPath invocation
Date: Thu, 19 Sep 2024 00:16:06 +0000
Message-ID: <342911.patch.f6e2fb5e11f4@nixpkgs.nixlore.dev>
In-Reply-To: <342911@nixpkgs.nixlore.dev>
References: <342911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342911/commits/f6e2fb5e11f411c56b2076e27d270f2cabf80f40
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/tarsnap.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/tarsnap.nix b/nixos/modules/services/backup/tarsnap.nix
index ef531a0707c5..43493997931c 100644
--- a/nixos/modules/services/backup/tarsnap.nix
+++ b/nixos/modules/services/backup/tarsnap.nix
@@ -87,7 +87,7 @@ in
 
               cachedir = lib.mkOption {
                 type = lib.types.nullOr lib.types.path;
-                default = "/var/cache/tarsnap/${utils.lib.escapeSystemdPath config.keyfile}";
+                default = "/var/cache/tarsnap/${utils.escapeSystemdPath config.keyfile}";
                 defaultText = lib.literalExpression ''
                   "/var/cache/tarsnap/''${utils.escapeSystemdPath config.${options.keyfile}}"
                 '';
