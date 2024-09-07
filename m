From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] graphene: fix `tests.installedTests`
Date: Sat, 07 Sep 2024 11:49:25 +0000
Message-ID: <340294.patch.005b0d6ef55c@nixpkgs.nixlore.dev>
In-Reply-To: <340294@nixpkgs.nixlore.dev>
References: <340294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340294/commits/005b0d6ef55ce26badb81883a7394893ae791e6c
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glib`'s typelib was split from `gobject-introspection`.

`ImportError: Typelib file for namespace 'GObject', version '2.0' not found`
---
 pkgs/development/libraries/graphene/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/graphene/default.nix b/pkgs/development/libraries/graphene/default.nix
index 7b64aa2bc586..a1f3fee6656d 100644
--- a/pkgs/development/libraries/graphene/default.nix
+++ b/pkgs/development/libraries/graphene/default.nix
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
   in lib.optionalString withIntrospection ''
     if [ -x '${introspectionPy}' ] ; then
       wrapProgram '${introspectionPy}' \
-        --prefix GI_TYPELIB_PATH : "$out/lib/girepository-1.0"
+        --prefix GI_TYPELIB_PATH : "${lib.makeSearchPath "lib/girepository-1.0" [ glib.out (placeholder "out") ]}"
     fi
   '';
 
