From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hydra: unset SSL_CERT_FILE
Date: Sat, 31 Aug 2024 04:32:51 +0000
Message-ID: <338536.patch.2d8f095ab1eb@nixpkgs.nixlore.dev>
In-Reply-To: <338536@nixpkgs.nixlore.dev>
References: <338536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338536/commits/2d8f095ab1ebf755c34f8190636c5459b995292e
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An ancient comment says to unset this variable after 16.03. Considering
we've just gotten past 24.05, I think it's safe to remove this finally.

Tests still pass after this change.
---
 nixos/modules/services/continuous-integration/hydra/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
index 6702cec1f4f2..53ebdcb4646a 100644
--- a/nixos/modules/services/continuous-integration/hydra/default.nix
+++ b/nixos/modules/services/continuous-integration/hydra/default.nix
@@ -15,7 +15,6 @@ let
 
   env =
     { NIX_REMOTE = "daemon";
-      SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt"; # Remove in 16.03
       PGPASSFILE = "${baseDir}/pgpass";
       NIX_REMOTE_SYSTEMS = lib.concatStringsSep ":" cfg.buildMachinesFiles;
     } // lib.optionalAttrs (cfg.smtpHost != null) {
