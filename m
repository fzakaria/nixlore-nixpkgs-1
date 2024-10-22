From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/wakapi: fix typo in warning conditional
Date: Tue, 22 Oct 2024 09:28:38 +0000
Message-ID: <350435.patch.c3ce64b13a18@nixpkgs.nixlore.dev>
In-Reply-To: <350435@nixpkgs.nixlore.dev>
References: <350435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350435/commits/c3ce64b13a18825ef34d51eca1b5b244e245bd26
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes the warning work as intended again.
---
 nixos/modules/services/web-apps/wakapi.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/wakapi.nix b/nixos/modules/services/web-apps/wakapi.nix
index ab322cad7aed..522c815e3ae3 100644
--- a/nixos/modules/services/web-apps/wakapi.nix
+++ b/nixos/modules/services/web-apps/wakapi.nix
@@ -196,7 +196,7 @@ in
     ];
 
     warnings = [
-      (lib.optionalString (cfg.db.createLocall -> cfg.db.dialect != "postgres") ''
+      (lib.optionalString (cfg.db.createLocally -> cfg.db.dialect != "postgres") ''
         You have enabled automatic database configuration, but the database dialect is not set to "posgres".
 
         The Wakapi module only supports for PostgreSQL. Please set `services.wakapi.database.createLocally`
