From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lxtask: fetch from the github repository
Date: Sat, 24 Aug 2024 19:34:01 +0000
Message-ID: <337075.patch.35e5fab91dbc@nixpkgs.nixlore.dev>
In-Reply-To: <337075@nixpkgs.nixlore.dev>
References: <337075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337075/commits/35e5fab91dbcd98df3d319e9ba1d88807285a2e8
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lxde/core/lxtask/default.nix | 28 +++++++++++++++-------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/lxde/core/lxtask/default.nix b/pkgs/desktops/lxde/core/lxtask/default.nix
index 2daece75cbd4..555ecca7b030 100644
--- a/pkgs/desktops/lxde/core/lxtask/default.nix
+++ b/pkgs/desktops/lxde/core/lxtask/default.nix
@@ -1,29 +1,39 @@
 { lib
 , stdenv
-, fetchurl
-, pkg-config
-, intltool
+, fetchFromGitHub
+, autoreconfHook
 , gtk3
+, intltool
 , libintl
+, pkg-config
 }:
 
 stdenv.mkDerivation rec {
   pname = "lxtask";
   version = "0.1.10";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/lxde/${pname}-${version}.tar.xz";
-    sha256 = "0b2fxg8jjjpk219gh7qa18g45365598nd2bq7rrq0bdvqjdxy5i2";
+  src = fetchFromGitHub {
+    owner = "lxde";
+    repo = "lxtask";
+    rev = version;
+    hash = "sha256-8NCtcEioyaRs4bTWjv0NLu6+kgP/Z68baV2v+oW9hdo=";
   };
 
-  nativeBuildInputs = [ pkg-config intltool ];
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    pkg-config
+  ];
 
-  buildInputs = [ gtk3 libintl ];
+  buildInputs = [
+    gtk3
+    libintl
+  ];
 
   configureFlags = [ "--enable-gtk3" ];
 
   meta = with lib; {
-    homepage = "https://wiki.lxde.org/en/LXTask";
+    homepage = "http://lxde.sourceforge.net/";
     description = "Lightweight and desktop independent task manager";
     mainProgram = "lxtask";
     longDescription = ''
