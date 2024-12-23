From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffin: libgbm -> mesa
Date: Mon, 23 Dec 2024 14:24:40 +0000
Message-ID: <367656.patch.026ea4ed07d1@nixpkgs.nixlore.dev>
In-Reply-To: <367656@nixpkgs.nixlore.dev>
References: <367656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367656/commits/026ea4ed07d1089bbc840ba8ee06d3f4c97911f9
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: 656cab83ce77eb5a391bd80ea3bd8cc735079ae1
ref: 8b65c67d9b97c5d69107f490c0ca113cefe1ce40
---
 pkgs/by-name/mu/muffin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index 44e2f83f7887..69654afc27e3 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -24,7 +24,7 @@
   libXdamage,
   libxkbcommon,
   libXtst,
-  libgbm,
+  mesa,
   meson,
   ninja,
   pipewire,
@@ -66,7 +66,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     desktop-file-utils
-    libgbm
     meson
     ninja
     pkg-config
@@ -106,6 +105,7 @@ stdenv.mkDerivation rec {
     json-glib
     libXtst
     graphene
+    mesa # actually uses eglmesaext
   ];
 
   mesonFlags = [
