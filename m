From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlJitPackages.timescaledb: fix build
Date: Wed, 19 Mar 2025 20:42:09 +0000
Message-ID: <391374.patch.7106b623945e@nixpkgs.nixlore.dev>
In-Reply-To: <391374@nixpkgs.nixlore.dev>
References: <391374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391374/commits/7106b623945e327c7b2275b98bbc50d4d74cb89c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 4644441ba44d..1c1117b2d831 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -34,7 +34,6 @@ postgresqlBuildExtension rec {
     (lib.cmakeBool "REGRESS_CHECKS" false)
     (lib.cmakeBool "TAP_CHECKS" false)
     (lib.cmakeBool "APACHE_ONLY" (!enableUnfree))
-    (lib.cmakeBool "LINTER" (!stdenv.hostPlatform.isDarwin))
   ];
 
   # Fix the install phase which tries to install into the pgsql extension dir,
