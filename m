From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uemacs: fix cross
Date: Thu, 15 May 2025 04:33:41 +0000
Message-ID: <407243.patch.4597d8af38ae@nixpkgs.nixlore.dev>
In-Reply-To: <407243@nixpkgs.nixlore.dev>
References: <407243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407243/commits/4597d8af38ae28cf2ecc064532f6cf270450706b
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ue/uemacs/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ue/uemacs/package.nix b/pkgs/by-name/ue/uemacs/package.nix
index 85220eea6059..0be797814adb 100644
--- a/pkgs/by-name/ue/uemacs/package.nix
+++ b/pkgs/by-name/ue/uemacs/package.nix
@@ -15,9 +15,7 @@ gccStdenv.mkDerivation {
     hash = "sha256-QSouqZiBmKBU6FqRRfWtTGRIl5sqJ8tVPYwdytt/43w=";
   };
 
-  nativeBuildInputs = [
-    ncurses
-  ];
+  buildInputs = [ ncurses ];
 
   postPatch = ''
     substituteInPlace Makefile --replace "lcurses" "lncurses"
@@ -26,6 +24,12 @@ gccStdenv.mkDerivation {
 
     substituteInPlace epath.h --replace "/usr/global/lib/" "$out/share/uemacs/"
   '';
+  
+  makeFlags = [ "CC=${gccStdenv.cc.targetPrefix}cc" ];
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
 
   installPhase = ''
     mkdir -p $out/{bin,share/uemacs}
