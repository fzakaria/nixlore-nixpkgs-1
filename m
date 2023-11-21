From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_079/100]_gnome-tecla:_45.alpha_=E2=86=92_45.rc?=
Date: Tue, 21 Nov 2023 19:51:07 +0000
Message-ID: <269032.patch.b17643a71295@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/b17643a71295781295c37d695497bb20db2653bf
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/tecla/-/compare/45.alpha...45.rc

As said in NEWS: "Build fixes for NixOS"

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/applications/misc/gnome-tecla/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/misc/gnome-tecla/default.nix b/pkgs/applications/misc/gnome-tecla/default.nix
index 073b8e99cd15..690e2ba19b29 100644
--- a/pkgs/applications/misc/gnome-tecla/default.nix
+++ b/pkgs/applications/misc/gnome-tecla/default.nix
@@ -15,18 +15,13 @@
 
 stdenv.mkDerivation rec {
   pname = "tecla";
-  version = "45.alpha";
+  version = "45.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-dl96ZD5aHaqd7ywMg988ZRrkveBVM9ZO4VWeuzxOjr0=";
+    hash = "sha256-CoXf7zXZ2mwuGAE/ow4NkBTyu+2qt1PUU6LgRzeQvJU=";
   };
 
-  postPatch = ''
-    # https://gitlab.gnome.org/GNOME/tecla/-/merge_requests/8
-    substituteInPlace src/tecla-util.c --replace "xdg[PATH_MAX]" "xdg[1024]"
-  '';
-
   nativeBuildInputs = [
     meson
     ninja
