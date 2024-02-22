From: "Kirill" <sh.kiruh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update gogs.nix
Date: Thu, 22 Feb 2024 12:41:31 +0000
Message-ID: <290628.patch.ae056780a63f@nixpkgs.nixlore.dev>
In-Reply-To: <290628@nixpkgs.nixlore.dev>
References: <290628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290628/commits/ae056780a63f99f04d576b79c8194463300ec534
X-GitHub-Login: shitikovkirill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix problem to connect Gogs to postgres
---
 nixos/modules/services/misc/gogs.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/misc/gogs.nix b/nixos/modules/services/misc/gogs.nix
index 9bf7e4aab814..282891e4ba3e 100644
--- a/nixos/modules/services/misc/gogs.nix
+++ b/nixos/modules/services/misc/gogs.nix
@@ -5,6 +5,7 @@ with lib;
 let
   cfg = config.services.gogs;
   opt = options.services.gogs;
+  sslMode = if cfg.database.type == "postgres" then "SSL_MODE = disable" else "";
   configFile = pkgs.writeText "app.ini" ''
     BRAND_NAME = ${cfg.appName}
     RUN_USER = ${cfg.user}
@@ -17,6 +18,7 @@ let
     USER = ${cfg.database.user}
     PASSWORD = #dbpass#
     PATH = ${cfg.database.path}
+    ${sslMode}
 
     [repository]
     ROOT = ${cfg.repositoryRoot}
