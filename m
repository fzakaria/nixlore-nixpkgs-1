From: "Michael Schneider" <michi@aegidien.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: fix passthru when using withPackages
Date: Mon, 28 Oct 2024 19:56:31 +0000
Message-ID: <351968.patch.84d3b45b8eb1@nixpkgs.nixlore.dev>
In-Reply-To: <351968@nixpkgs.nixlore.dev>
References: <351968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351968/commits/84d3b45b8eb168e890431d0dc9c1f8a1df8b4aaf
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 4054d8adde1d..663c61114fe8 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -332,8 +332,9 @@ let
 
     pathsToLink = ["/"];
 
-    passthru.version = postgresql.version;
-    passthru.psqlSchema = postgresql.psqlSchema;
+    passthru = postgresql.passthru // {
+      inherit (postgresql) version;
+    };
   };
 
 in
