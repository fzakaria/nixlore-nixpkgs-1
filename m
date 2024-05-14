From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] glib: use mesonCheckFlags
Date: Tue, 14 May 2024 09:35:57 +0000
Message-ID: <311613.patch.da0cb25032c0@nixpkgs.nixlore.dev>
In-Reply-To: <311613@nixpkgs.nixlore.dev>
References: <311613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311613/commits/da0cb25032c099bbf36b149802b8fca1b56f6f10
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glib/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 70d24842a86e..a6c70d830c32 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -269,13 +269,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $PWD/glib/libglib-${librarySuffix} $out/lib/libglib-${librarySuffix}
   '';
 
-  checkPhase = ''
-    runHook preCheck
-
-    meson test --print-errorlogs
-
-    runHook postCheck
-  '';
+  mesonCheckFlags = [ "--print-errorlogs" ];
 
   postCheck = ''
     rm $out/lib/libgobject-${librarySuffix}
