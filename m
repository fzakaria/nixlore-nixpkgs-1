From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cairo: pull upstream fix for "out of memory" errors
Date: Mon, 25 Nov 2024 15:40:51 +0000
Message-ID: <359029.patch.6b576a6964f7@nixpkgs.nixlore.dev>
In-Reply-To: <359029@nixpkgs.nixlore.dev>
References: <359029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359029/commits/6b576a6964f7bd4aa84ce508be1ad8cc3d90007c
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Issue #358284 Victor Engmark reports that some PDF conversions are
failing with "out of memory" errors from `cairo`. ppenguin found the
upstream fix that handles it. Let's pull it in.

Closes: https://github.com/NixOS/nixpkgs/issues/358284
---
 pkgs/by-name/ca/cairo/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 8ed46ae3efb5..8507d9f28667 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, gtk-doc, meson, ninja, pkg-config, python3
+{ lib, stdenv, fetchurl, fetchpatch, gtk-doc, meson, ninja, pkg-config, python3
 , docbook_xsl, fontconfig, freetype, libpng, pixman, zlib
 , x11Support? !stdenv.hostPlatform.isDarwin || true, libXext, libXrender
 , gobjectSupport ? true, glib
@@ -41,6 +41,16 @@ in {
     Carbon
   ]);
 
+  patches = [
+    # Pull upstream fix to fix "out of memory" errors:
+    #   https://gitlab.freedesktop.org/cairo/cairo/-/merge_requests/595
+    (fetchpatch {
+      name = "fix-oom.patch";
+      url = "https://gitlab.freedesktop.org/cairo/cairo/-/commit/b9eed915f9a67380e7ef9d8746656455c43f67e2.patch";
+      hash = "sha256-iWYxMVeNpseClSTf7BfU9GBe+tJWc+DUJWTWE5MnGh4=";
+    })
+  ];
+
   propagatedBuildInputs = [ fontconfig freetype pixman libpng zlib ]
     ++ optionals x11Support [ libXext libXrender ]
     ++ optionals xcbSupport [ libxcb ]
