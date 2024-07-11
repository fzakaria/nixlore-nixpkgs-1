From: "euxane" <euxane.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/zoneminder: set fcgiwrap socket owner
Date: Thu, 11 Jul 2024 13:45:06 +0000
Message-ID: <326315.patch.895f2255dfd5@nixpkgs.nixlore.dev>
In-Reply-To: <326315@nixpkgs.nixlore.dev>
References: <326315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326315/commits/895f2255dfd5b9bda55048bf1fabb153af7b928e
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/zoneminder.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/zoneminder.nix b/nixos/modules/services/misc/zoneminder.nix
index 8db63d538633..928077ced0d2 100644
--- a/nixos/modules/services/misc/zoneminder.nix
+++ b/nixos/modules/services/misc/zoneminder.nix
@@ -206,6 +206,7 @@ in {
         process.prefork = cfg.cameras;
         process.user = user;
         process.group = group;
+        socket = { inherit (config.services.nginx) user group; };
       };
 
       mysql = lib.mkIf cfg.database.createLocally {
