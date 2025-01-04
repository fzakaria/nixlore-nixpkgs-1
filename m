From: "Illia Pshonkin" <sudokamikaze@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixos/victoriametrics: Review fixes
Date: Sat, 04 Jan 2025 22:44:10 +0000
Message-ID: <370996.patch.5d4ba65ca36f@nixpkgs.nixlore.dev>
In-Reply-To: <370996@nixpkgs.nixlore.dev>
References: <370996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370996/commits/5d4ba65ca36fffa7c7cc191e2c31c2c00ba314a9
X-GitHub-Login: Sudokamikaze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/victoriametrics.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/databases/victoriametrics.nix b/nixos/modules/services/databases/victoriametrics.nix
index f1bba02ad7ba..8d64d135a27f 100644
--- a/nixos/modules/services/databases/victoriametrics.nix
+++ b/nixos/modules/services/databases/victoriametrics.nix
@@ -171,9 +171,9 @@ in
         );
 
         DynamicUser = true;
-        LoadCredential = lib.optional (cfg.basicAuthPasswordFile != null) [
-          "basic_auth_password:${cfg.basicAuthPasswordFile}"
-        ];
+        LoadCredential = lib.optionals (
+          cfg.basicAuthPasswordFile != null
+        ) "basic_auth_password:${cfg.basicAuthPasswordFile}";
 
         RestartSec = 1;
         Restart = "on-failure";
