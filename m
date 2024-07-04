From: "Enric Morales" <me@enric.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] basedpyright: fix docstubs linking target
Date: Thu, 04 Jul 2024 15:33:02 +0000
Message-ID: <324592.patch.11a222e2cd55@nixpkgs.nixlore.dev>
In-Reply-To: <324592@nixpkgs.nixlore.dev>
References: <324592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324592/commits/11a222e2cd551c0be2106ca044540a31ef335418
X-GitHub-Login: kiike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/basedpyright/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/basedpyright/package.nix b/pkgs/by-name/ba/basedpyright/package.nix
index 053ab265301b..059d2bf40ed4 100644
--- a/pkgs/by-name/ba/basedpyright/package.nix
+++ b/pkgs/by-name/ba/basedpyright/package.nix
@@ -75,7 +75,7 @@ let
     ];
   };
 
-  docstubs = stdenvNoCC.mkDerivation {
+  pyright-docstubs = stdenvNoCC.mkDerivation {
     name = "docstubs";
     inherit src;
     buildInputs = [ docify ];
@@ -98,14 +98,15 @@ buildNpmPackage rec {
 
   postPatch = ''
     chmod +w ../../
-    mkdir ../../docstubs
-    ln -s ${docstubs}/stubs ../../docstubs
+    ln -s ${pyright-docstubs}/ ../../docstubs
     ln -s ${pyright-root}/node_modules ../../node_modules
     chmod +w ../pyright-internal
     ln -s ${pyright-internal}/node_modules ../pyright-internal/node_modules
   '';
 
   postInstall = ''
+    # unlink $out/lib/node_modules/basedpyright/dist/typeshed-fallback
+    # ln -s ${pyright-docstubs} $out/lib/node_modules/basedpyright/dist/typeshed-fallback
     mv "$out/bin/pyright" "$out/bin/basedpyright"
     mv "$out/bin/pyright-langserver" "$out/bin/basedpyright-langserver"
   '';
