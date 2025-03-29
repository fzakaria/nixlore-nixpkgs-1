From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsview: unbreak on GCC 14, modernize
Date: Sat, 29 Mar 2025 23:38:30 +0000
Message-ID: <394471.patch.9d9c11e35e6a@nixpkgs.nixlore.dev>
In-Reply-To: <394471@nixpkgs.nixlore.dev>
References: <394471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394471/commits/9d9c11e35e6a24512ec2fa59f6db348de6225e6c
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/dsview/default.nix      | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/science/electronics/dsview/default.nix b/pkgs/applications/science/electronics/dsview/default.nix
index 0141bd2ebadc..44a1e07ced10 100644
--- a/pkgs/applications/science/electronics/dsview/default.nix
+++ b/pkgs/applications/science/electronics/dsview/default.nix
@@ -16,7 +16,7 @@
   desktopToDarwinBundle,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "dsview";
 
   version = "1.3.2";
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "DreamSourceLab";
     repo = "DSView";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-d/TfCuJzAM0WObOiBhgfsTirlvdROrlCm+oL1cqUrIs=";
   };
 
@@ -33,6 +33,9 @@ stdenv.mkDerivation rec {
     ./install.patch
   ];
 
+  # /build/source/libsigrok4DSL/strutil.c:343:19: error: implicit declaration of function 'strcasecmp'; did you mean 'g_strcasecmp'? []
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -49,15 +52,15 @@ stdenv.mkDerivation rec {
     python3
   ] ++ lib.optional stdenv.hostPlatform.isLinux qtwayland;
 
-  meta = with lib; {
+  meta = {
     description = "GUI program for supporting various instruments from DreamSourceLab, including logic analyzer, oscilloscope, etc";
     mainProgram = "DSView";
     homepage = "https://www.dreamsourcelab.com/";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [
       bachp
       carlossless
     ];
   };
-}
+})
