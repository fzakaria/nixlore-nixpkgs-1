From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/shiori: fix nixos types for paths
Date: Sat, 27 Apr 2024 02:43:55 +0000
Message-ID: <307123.patch.992f8bf968f2@nixpkgs.nixlore.dev>
In-Reply-To: <307123@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123/commits/992f8bf968f23b026ed5355332d3b2434ea5515b
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/shiori.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/shiori.nix b/nixos/modules/services/web-apps/shiori.nix
index 208b5432ef8a..53662010070c 100644
--- a/nixos/modules/services/web-apps/shiori.nix
+++ b/nixos/modules/services/web-apps/shiori.nix
@@ -31,7 +31,7 @@ in {
       };
 
       environmentFile = lib.mkOption {
-        type = lib.types.null or lib.types.path;
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/path/to/environmentFile";
         description = ''
@@ -42,7 +42,7 @@ in {
       };
 
       databaseUrl = lib.mkOption {
-        type = lib.types.null or lib.types.str;
+        type = lib.types.nullOr lib.types.str;
         default = null;
         example = "postgresql:///shiori?host=/run/postgresql";
         description = "The connection URL to connect to MySQL or PostgreSQL";
