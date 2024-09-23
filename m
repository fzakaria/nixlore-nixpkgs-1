From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] postgresql: simplify systemdSupport default value
Date: Mon, 23 Sep 2024 20:18:42 +0000
Message-ID: <344051.patch.a7fdf2256ae6@nixpkgs.nixlore.dev>
In-Reply-To: <344051@nixpkgs.nixlore.dev>
References: <344051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344051/commits/a7fdf2256ae643876035c863dc9bbd3fd95101da
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd is not available on static platforms, so the isStatic check is
redundant.
---
 pkgs/servers/sql/postgresql/generic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index e92b3eac18fe..49c35b2ac62b 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -9,8 +9,7 @@ let
 
       , removeReferencesTo, writeShellApplication
 
-      # This is important to obtain a version of `libpq` that does not depend on systemd.
-      , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs && !stdenv.hostPlatform.isStatic
+      , systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs
       , enableSystemd ? null
       , gssSupport ? with stdenv.hostPlatform; !isWindows && !isStatic
 
