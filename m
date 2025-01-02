From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] gtk2: fix cross / strictDeps build
Date: Thu, 02 Jan 2025 14:38:36 +0000
Message-ID: <370256.patch.70ffa2d78517@nixpkgs.nixlore.dev>
In-Reply-To: <370256@nixpkgs.nixlore.dev>
References: <370256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370256/commits/70ffa2d78517310567ea2a5168f018cbd3d36f21
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/2.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 9b1a3fc32439..d1abe9b8e035 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = finalAttrs.setupHooks ++ [
+    gdk-pixbuf
     gettext
     gobject-introspection
     perl
