From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] share-preview: fix build on darwin
Date: Fri, 24 May 2024 06:49:27 +0000
Message-ID: <314199.patch.109dff3b44bd@nixpkgs.nixlore.dev>
In-Reply-To: <314199@nixpkgs.nixlore.dev>
References: <314199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314199/commits/109dff3b44bd6d783e4e744d3d6bc83f8bf55409
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bc26aacc972c84bd936aa896783eb3d0a2679e8a)
---
 pkgs/by-name/sh/share-preview/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/sh/share-preview/package.nix b/pkgs/by-name/sh/share-preview/package.nix
index 6e621efa39c6..093bbaf33270 100644
--- a/pkgs/by-name/sh/share-preview/package.nix
+++ b/pkgs/by-name/sh/share-preview/package.nix
@@ -12,6 +12,7 @@
   desktop-file-utils,
   libadwaita,
   openssl,
+  darwin,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,8 +46,15 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libadwaita
     openssl
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Foundation
+    darwin.apple_sdk.frameworks.SystemConfiguration
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString (
+    lib.optionals stdenv.isDarwin [ "-Wno-error=incompatible-function-pointer-types" ]
+  );
+
   meta = {
     description = "Preview and debug websites metadata tags for social media share";
     homepage = "https://apps.gnome.org/SharePreview";
