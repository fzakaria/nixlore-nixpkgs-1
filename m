From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] postgresqlPackages.plv8: mark as broken on darwin
Date: Fri, 21 Mar 2025 21:22:49 +0000
Message-ID: <391950.patch.c0f7566ed5b8@nixpkgs.nixlore.dev>
In-Reply-To: <391950@nixpkgs.nixlore.dev>
References: <391950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391950/commits/c0f7566ed5b80f185f8b1371a184f455a1d13a85
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin seems to be principially supported according to upstream's issue
tracker[1], but it fails to build. Thus marking as broken instead of
unsupported.

[1]: https://github.com/plv8/plv8/issues/303#issuecomment-424883342
---
 pkgs/servers/sql/postgresql/ext/plv8/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/plv8/package.nix b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
index 7a0327061263..5b4423171934 100644
--- a/pkgs/servers/sql/postgresql/ext/plv8/package.nix
+++ b/pkgs/servers/sql/postgresql/ext/plv8/package.nix
@@ -134,10 +134,8 @@ postgresqlBuildExtension (finalAttrs: {
     homepage = "https://plv8.github.io/";
     changelog = "https://github.com/plv8/plv8/blob/r${finalAttrs.version}/Changes";
     maintainers = [ ];
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
+    platforms = postgresql.meta.platforms;
     license = lib.licenses.postgresql;
+    broken = stdenv.hostPlatform.isDarwin;
   };
 })
