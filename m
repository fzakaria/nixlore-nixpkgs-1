From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mars: cleanup
Date: Wed, 12 Mar 2025 23:00:18 +0000
Message-ID: <389383.patch.fc12525b0c9e@nixpkgs.nixlore.dev>
In-Reply-To: <389383@nixpkgs.nixlore.dev>
References: <389383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389383/commits/fc12525b0c9ec7f6e69b8d9d30574813e25dae85
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mars/package.nix | 31 ++++++++++++++++++++-----------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ma/mars/package.nix b/pkgs/by-name/ma/mars/package.nix
index 5742a01851cb..9be9c785c5bd 100644
--- a/pkgs/by-name/ma/mars/package.nix
+++ b/pkgs/by-name/ma/mars/package.nix
@@ -3,31 +3,36 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  libGLU,
+  fribidi,
   libGL,
+  libGLU,
   sfml,
-  fribidi,
   taglib,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   pname = "mars";
-  version = "unstable-17.10.2021";
+  version = "0-unstable-2021-10-17";
 
   src = fetchFromGitHub {
     owner = "thelaui";
     repo = "M.A.R.S.";
     rev = "84664cda094efe6e49d9b1550e4f4f98c33eefa2";
-    sha256 = "sha256-SWLP926SyVTjn+UT1DCaJSo4Ue0RbyzImVnlNJQksS0=";
+    hash = "sha256-SWLP926SyVTjn+UT1DCaJSo4Ue0RbyzImVnlNJQksS0=";
   };
+
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [
-    libGLU
+    fribidi
     libGL
+    libGLU
     sfml
-    fribidi
     taglib
   ];
+
   installPhase = ''
+    runHook preInstall
+
     cd ..
     mkdir -p "$out/share/mars/"
     mkdir -p "$out/bin/"
@@ -39,12 +44,16 @@ stdenv.mkDerivation rec {
     exec "$out/bin/mars.bin" "\$@"
     EOF
     chmod +x "$out/bin/mars"
+
+    runHook postInstall
   '';
-  meta = with lib; {
+
+  meta = {
     homepage = "https://mars-game.sourceforge.net/";
     description = "Game about fighting with ships in a 2D space setting";
-    license = licenses.gpl3Plus;
-    maintainers = [ maintainers.astsmtl ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.astsmtl ];
+    platforms = lib.platforms.linux;
+    mainProgram = "mars";
   };
 }
