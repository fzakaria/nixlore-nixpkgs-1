From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: allow settting goModulesDrv
Date: Mon, 09 Dec 2024 15:45:44 +0000
Message-ID: <363617.patch.2f4fc3c0350b@nixpkgs.nixlore.dev>
In-Reply-To: <363617@nixpkgs.nixlore.dev>
References: <363617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363617/commits/2f4fc3c0350b20b51983761e7bbe6416bfc32c64
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/build-support/go/module.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index d0766faeaaf6..92ca5997926c 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -11,6 +11,13 @@
   # A function to override the `goModules` derivation.
 , overrideModAttrs ? (finalAttrs: previousAttrs: { })
 
+  # A derivation that contains the vendored dependencies.
+  # Incompatible with `overrideModAttrs`.
+  # Remember to inherit relevant attrs like `vendorHash` and `proxyVendor`
+  # so the builder has the necessary information on how to handle the 
+  # modules derivation.
+, goModulesDrv ? null
+
   # Directory to the `go.mod` and `go.sum` relative to the `src`.
 , modRoot ? "./"
 
@@ -69,8 +76,9 @@ in
   args
   // {
 
-  inherit modRoot vendorHash deleteVendor proxyVendor;
-  goModules = if (finalAttrs.vendorHash == null) then "" else
+  inherit modRoot vendorHash deleteVendor proxyVendor goModulesDrv;
+  goModules = if (finalAttrs.goModulesDrv != null) then finalAttrs.goModulesDrv else
+    if (finalAttrs.vendorHash == null) then "" else
   (stdenv.mkDerivation {
     name = "${finalAttrs.name or "${finalAttrs.pname}-${finalAttrs.version}"}-go-modules";
 
