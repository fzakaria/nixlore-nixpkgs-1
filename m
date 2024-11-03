From: "Sam Rose" <samuel@supabase.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] postgresqlPackages.pljava: move PATH manipulation to preBuild
Date: Sun, 03 Nov 2024 23:11:46 +0000
Message-ID: <353530.patch.7864c58fafae@nixpkgs.nixlore.dev>
In-Reply-To: <353530@nixpkgs.nixlore.dev>
References: <353530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353530/commits/7864c58fafae83285e454731a0251872dc0d06d5
X-GitHub-Login: samrose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pljava.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pljava.nix b/pkgs/servers/sql/postgresql/ext/pljava.nix
index e4eb37bb3fc7..7ffb4194eca0 100644
--- a/pkgs/servers/sql/postgresql/ext/pljava.nix
+++ b/pkgs/servers/sql/postgresql/ext/pljava.nix
@@ -46,7 +46,7 @@ maven.buildMavenPackage rec {
     which
   ];
 
-  buildPhase = ''
+  preBuild = ''
     export PATH=$(lib.makeBinPath [ postgresql ]):$PATH
   '';
 
