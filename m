From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] librsvg: Put vala behind gobject-introspection conditional
Date: Fri, 07 Feb 2025 18:50:56 +0000
Message-ID: <380170.patch.f0a6620784a9@nixpkgs.nixlore.dev>
In-Reply-To: <380170@nixpkgs.nixlore.dev>
References: <380170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380170/commits/f0a6620784a99f69c4fa3563b4b219ad9eca9234
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vala` depends on `gobject-introspection`
---
 pkgs/development/libraries/librsvg/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 1c2b33ec094d..4f6e93674408 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -89,12 +89,12 @@ stdenv.mkDerivation (finalAttrs: {
       cargo-c
       cargo-auditable-cargo-wrapper
       python3Packages.docutils
-      vala
       rustPlatform.cargoSetupHook
     ]
     ++ lib.optionals withIntrospection [
       gobject-introspection
       gi-docgen
+      vala # vala bindings require GObject introspection
     ];
 
   buildInputs =
@@ -104,7 +104,9 @@ stdenv.mkDerivation (finalAttrs: {
       dav1d
       pango
       freetype
-      vala
+    ]
+    ++ lib.optionals withIntrospection [
+      vala # for share/vala/Makefile.vapigen
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       Foundation
