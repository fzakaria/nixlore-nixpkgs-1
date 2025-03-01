From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speechd: 0.11.5 -> 0.12.0
Date: Sat, 01 Mar 2025 11:28:41 +0000
Message-ID: <386063.patch.c7918a00da88@nixpkgs.nixlore.dev>
In-Reply-To: <386063@nixpkgs.nixlore.dev>
References: <386063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386063/commits/c7918a00da88a1cd6f9247f8bbff664419f34955
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speechd/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index 2947cf31bdb7..4c4496c5086e 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -38,11 +38,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "speech-dispatcher";
-  version = "0.11.5";
+  version = "0.12.0";
 
   src = fetchurl {
-    url = "https://github.com/brailcom/speechd/releases/download/${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-HOR1n/q7rxrrQzpewHOb4Gdum9+66URKezvhsq8+wSs=";
+    url = "https://github.com/brailcom/speechd/releases/download/${version}/speech-dispatcher-${version}.tar.gz";
+    hash = "sha256-4d0L+iS4M4VF4WVFEzCt9RxMDcqGKxtn52+6UULbu3Q=";
   };
 
   patches =
@@ -122,7 +122,7 @@ stdenv.mkDerivation rec {
     ];
 
   postPatch = ''
-    substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${svox}/share/pico/lang"
+    substituteInPlace src/modules/pico.c --replace-fail "/usr/share/pico/lang" "${svox}/share/pico/lang"
   '';
 
   postInstall =
@@ -137,16 +137,16 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     description =
       "Common interface to speech synthesis" + lib.optionalString libsOnly " - client libraries only";
     homepage = "https://devel.freebsoft.org/speechd";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       berce
       jtojnar
     ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
     mainProgram = "speech-dispatcher";
   };
 }
