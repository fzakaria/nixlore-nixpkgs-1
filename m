From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcs50: clean up build steps
Date: Sat, 30 Mar 2024 13:47:52 +0000
Message-ID: <300242.patch.b8051b408fca@nixpkgs.nixlore.dev>
In-Reply-To: <300242@nixpkgs.nixlore.dev>
References: <300242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300242/commits/b8051b408fca6275bc601c20c12150d98cbb50f7
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcs50/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcs50/default.nix b/pkgs/development/libraries/libcs50/default.nix
index a2625b3fab52..36a8a27023ac 100644
--- a/pkgs/development/libraries/libcs50/default.nix
+++ b/pkgs/development/libraries/libcs50/default.nix
@@ -11,14 +11,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-A4CEU5wfwykVTDIsKZnQ8co+6RwBGYGZEZxRFzQTKBI=";
   };
 
+  patchPhase = ''
+    sed -i -e /ldconfig/d Makefile
+  '';
+
   nativeBuildInputs = lib.optionals stdenv.isDarwin [ fixDarwinDylibNames ];
 
   installPhase = ''
     runHook preInstall
-    mkdir $out
-    cp -R build/lib $out/lib
-    cp -R build/include $out/include
+    make install DESTDIR="$out"
+  '' + lib.optionalString stdenv.isLinux ''
     ln -sf $out/lib/libcs50.so.11.0.2 $out/lib/libcs50.so.11
+  '' + ''
     runHook postInstall
   '';
 
@@ -26,5 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/cs50/libcs50";
     description = "CS50 Library for C";
     license = licenses.gpl3Only;
+    # At least tested on these but maybe this works on more?
+    platforms = lib.platforms.unix;
   };
 })
