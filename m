From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/minio: use mkRenamedOptionModuleWith to rename configDir -> certsDir
Date: Mon, 12 Feb 2024 02:59:57 +0000
Message-ID: <288183.patch.0b5a7681a821@nixpkgs.nixlore.dev>
In-Reply-To: <288183@nixpkgs.nixlore.dev>
References: <288183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288183/commits/0b5a7681a821ac0f02ef23bdc8d870a116727c74
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 nixos/modules/services/web-servers/minio.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
index 9d4718a4e474..afa22001da3c 100644
--- a/nixos/modules/services/web-servers/minio.nix
+++ b/nixos/modules/services/web-servers/minio.nix
@@ -89,6 +89,11 @@ in
   };
 
   config = mkIf cfg.enable {
+    imports = [(lib.mkRenamedOptionModuleWith {
+      sinceRelease = 2411;
+      from = ["services" "minio" "configDir"];
+      to = ["services" "minio" "certsDir" ];
+    })];
     warnings = optional ((cfg.accessKey != "") || (cfg.secretKey != "")) "services.minio.`accessKey` and services.minio.`secretKey` are deprecated, please use services.minio.`rootCredentialsFile` instead.";
 
     systemd = lib.mkMerge [{
