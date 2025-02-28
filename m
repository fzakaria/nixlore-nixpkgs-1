From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] postgresql: move CFLAGS comment
Date: Fri, 28 Feb 2025 18:12:48 +0000
Message-ID: <385859.patch.f9765933f425@nixpkgs.nixlore.dev>
In-Reply-To: <385859@nixpkgs.nixlore.dev>
References: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859/commits/f9765933f425b9caa7e4fb0d7b084a04490b1c7e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only applies to CFLAGS, not all of env.
---
 pkgs/servers/sql/postgresql/generic.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 3af2abd7dd92..9a600a9548ed 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -243,12 +243,12 @@ let
 
       buildFlags = [ "world" ];
 
-      # libpgcommon.a and libpgport.a contain all paths returned by pg_config and are linked
-      # into all binaries. However, almost no binaries actually use those paths. The following
-      # flags will remove unused sections from all shared libraries and binaries - including
-      # those paths. This avoids a lot of circular dependency problems with different outputs,
-      # and allows splitting them cleanly.
       env = {
+        # libpgcommon.a and libpgport.a contain all paths returned by pg_config and are linked
+        # into all binaries. However, almost no binaries actually use those paths. The following
+        # flags will remove unused sections from all shared libraries and binaries - including
+        # those paths. This avoids a lot of circular dependency problems with different outputs,
+        # and allows splitting them cleanly.
         CFLAGS =
           "-fdata-sections -ffunction-sections"
           + (if stdenv'.cc.isClang then " -flto" else " -fmerge-constants -Wl,--gc-sections");
