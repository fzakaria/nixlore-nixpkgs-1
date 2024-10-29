From: =?utf-8?q?Kasper_Ga=C5=82kowski?= <galkowskikasper@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nyxt: remove old workaround
Date: Tue, 29 Oct 2024 08:10:26 +0000
Message-ID: <352051.patch.ed71f1425175@nixpkgs.nixlore.dev>
In-Reply-To: <352051@nixpkgs.nixlore.dev>
References: <352051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352051/commits/ed71f1425175a41d9f474062b7d3468793f494ad
X-GitHub-Login: Uthar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues this patch addressed are now fixed upstream
---
 pkgs/applications/networking/browsers/nyxt/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/networking/browsers/nyxt/default.nix b/pkgs/applications/networking/browsers/nyxt/default.nix
index 0fb67d46bc09..6ff4976f00c8 100644
--- a/pkgs/applications/networking/browsers/nyxt/default.nix
+++ b/pkgs/applications/networking/browsers/nyxt/default.nix
@@ -39,14 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     stripRoot = false;
   };
 
-  # for sbcl 2.4.3
-  postPatch = ''
-    substituteInPlace _build/cl-gobject-introspection/src/init.lisp \
-       --replace-warn sb-ext::set-floating-point-modes sb-int:set-floating-point-modes
-    substituteInPlace _build/fset/Code/port.lisp \
-       --replace-warn sb-ext::once-only sb-int:once-only
-  '';
-
   nativeBuildInputs = [ wrapGAppsHook3 ];
 
   buildInputs = [
