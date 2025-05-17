From: "Max Wipfli" <mail@maxwipfli.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] fbpanel: correctly apply -Wno-error
Date: Sat, 17 May 2025 17:32:33 +0000
Message-ID: <408059.patch.ce15db64e647@nixpkgs.nixlore.dev>
In-Reply-To: <408059@nixpkgs.nixlore.dev>
References: <408059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408059/commits/ce15db64e647cb08ed0fcda5c08737f3932edabb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f6b62e03ed4e485506b194fd1ca4d572072c90ab)
---
 pkgs/by-name/fb/fbpanel/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fb/fbpanel/package.nix b/pkgs/by-name/fb/fbpanel/package.nix
index bf62ae6d41da..2572ff5a00c1 100644
--- a/pkgs/by-name/fb/fbpanel/package.nix
+++ b/pkgs/by-name/fb/fbpanel/package.nix
@@ -49,8 +49,10 @@ stdenv.mkDerivation {
   '';
 
   makeFlags = [ "V=1" ];
-  NIX_CFLAGS_COMPILE = [
+
+  env.NIX_CFLAGS_COMPILE = toString [
     "-Wno-error"
+    "-Wno-error=incompatible-pointer-types" # not implied by -Wno-error
     "-I${gdk-pixbuf-xlib.dev}/include/gdk-pixbuf-2.0"
   ];
 
