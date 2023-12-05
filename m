From: "eth3lbert" <eth3lbert+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pgroonga: build groonga with msgpack-c
Date: Tue, 05 Dec 2023 06:52:21 +0000
Message-ID: <272203.patch.234b6136566e@nixpkgs.nixlore.dev>
In-Reply-To: <272203@nixpkgs.nixlore.dev>
References: <272203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272203/commits/234b6136566eb37342fd02af9493041b7bfa01d6
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgroonga requires groonga with msgpack #272202.
---
 pkgs/servers/sql/postgresql/ext/pgroonga.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pgroonga.nix b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
index bb0f33490b7e..78dd305c98d6 100644
--- a/pkgs/servers/sql/postgresql/ext/pgroonga.nix
+++ b/pkgs/servers/sql/postgresql/ext/pgroonga.nix
@@ -10,7 +10,17 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ postgresql msgpack-c groonga ];
+  buildInputs =
+    let
+      groonga-with-msgpack = groonga.overrideAttrs (oa: {
+        buildInputs = oa.buildInputs ++ [ msgpack-c ];
+      });
+    in
+    [
+      postgresql
+      msgpack-c
+      groonga-with-msgpack
+    ];
 
   makeFlags = [
     "HAVE_MSGPACK=1"
