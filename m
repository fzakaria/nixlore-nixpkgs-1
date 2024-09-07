From: =?utf-8?q?Gabriel_Ostroluck=C3=BD?= <gadelat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazarr: Add missing dependency for PostgreSQL DB
Date: Sat, 07 Sep 2024 20:28:38 +0000
Message-ID: <340369.patch.6c1b81883847@nixpkgs.nixlore.dev>
In-Reply-To: <340369@nixpkgs.nixlore.dev>
References: <340369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340369/commits/6c1b8188384769f174c948c662c439897f64c6c6
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bazarr shipped with Nix currently doesn't support [PostgreSQL connection](https://wiki.bazarr.media/Additional-Configuration/PostgreSQL-Database/), because of this missing dependency
---
 pkgs/servers/bazarr/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/bazarr/default.nix b/pkgs/servers/bazarr/default.nix
index e30beee899ef..7b19d1df5633 100644
--- a/pkgs/servers/bazarr/default.nix
+++ b/pkgs/servers/bazarr/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
       ps.gevent-websocket
       ps.pillow
       ps.setuptools
+      ps.psycopg2
     ]))
   ] ++ runtimeProgDeps;
 
