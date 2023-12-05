From: "eth3lbert" <eth3lbert+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Revert "pgroonga: build groonga with msgpack-c"
Date: Tue, 05 Dec 2023 06:52:22 +0000
Message-ID: <272203.patch.000522dbf483@nixpkgs.nixlore.dev>
In-Reply-To: <272203@nixpkgs.nixlore.dev>
References: <272203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272203/commits/000522dbf4839dc956e62dfc9a374c713069fe7a
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 234b6136566eb37342fd02af9493041b7bfa01d6.
Based on the discussion and upstream documentation, it seems more
reasonable to add msgpack as a default dependency for groonga.
---
 pkgs/servers/sql/postgresql/ext/pgroonga.nix | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index 78dd305c98d6..bb0f33490b7e 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -10,17 +10,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs =
-    let
-      groonga-with-msgpack = groonga.overrideAttrs (oa: {
-        buildInputs = oa.buildInputs ++ [ msgpack-c ];
-      });
-    in
-    [
-      postgresql
-      msgpack-c
-      groonga-with-msgpack
-    ];
+  buildInputs = [ postgresql msgpack-c groonga ];
 
   makeFlags = [
     "HAVE_MSGPACK=1"
