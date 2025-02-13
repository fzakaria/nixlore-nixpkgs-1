From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlr-randr: 0.4.1 -> 0.5.0
Date: Thu, 13 Feb 2025 09:13:57 +0000
Message-ID: <381688.patch.d016fedb1924@nixpkgs.nixlore.dev>
In-Reply-To: <381688@nixpkgs.nixlore.dev>
References: <381688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381688/commits/d016fedb1924a0888f1a346a8ee381b7fa5f06bc
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/emersion/wlr-randr/-/tags
---
 pkgs/by-name/wl/wlr-randr/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/wl/wlr-randr/package.nix b/pkgs/by-name/wl/wlr-randr/package.nix
index 4064d5538bbf..95d57a5e3d83 100644
--- a/pkgs/by-name/wl/wlr-randr/package.nix
+++ b/pkgs/by-name/wl/wlr-randr/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromSourcehut,
+  fetchFromGitLab,
   meson,
   ninja,
   pkg-config,
@@ -11,13 +11,14 @@
 
 stdenv.mkDerivation rec {
   pname = "wlr-randr";
-  version = "0.4.1";
+  version = "0.5.0";
 
-  src = fetchFromSourcehut {
-    owner = "~emersion";
-    repo = pname;
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    owner = "emersion";
+    repo = "wlr-randr";
     rev = "v${version}";
-    hash = "sha256-2kWTVAi4hq2d9jQ6yBLVzm3x7n/oSvBdZ45WyjhXhc4=";
+    hash = "sha256-lHOGpY0IVnR8QdSqJbtIA4FkhmQ/zDiFNqqXyj8iw/s=";
   };
 
   strictDeps = true;
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Xrandr clone for wlroots compositors";
-    homepage = "https://git.sr.ht/~emersion/wlr-randr";
+    homepage = "https://gitlab.freedesktop.org/emersion/wlr-randr";
     license = licenses.mit;
     maintainers = with maintainers; [ ma27 ];
     platforms = platforms.linux;
