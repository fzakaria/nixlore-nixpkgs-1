From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lms: 3.56.0 -> 3.57.0
Date: Sat, 07 Sep 2024 21:59:34 +0000
Message-ID: <340390.patch.8b8a20d1b4e1@nixpkgs.nixlore.dev>
In-Reply-To: <340390@nixpkgs.nixlore.dev>
References: <340390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340390/commits/8b8a20d1b4e15f1740aa04ac72bd72e8a3242364
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lms/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/lm/lms/package.nix b/pkgs/by-name/lm/lms/package.nix
index 1fac7a82299e..099ac24e77ae 100644
--- a/pkgs/by-name/lm/lms/package.nix
+++ b/pkgs/by-name/lm/lms/package.nix
@@ -17,16 +17,18 @@
   libSM,
   libICE,
   stb,
+  openssl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "lms";
-  version = "3.56.0";
+  version = "3.57.0";
+
   src = fetchFromGitHub {
     owner = "epoupon";
     repo = "lms";
     rev = "v${version}";
-    hash = "sha256-o/wgh/PtFcTOmfl5H1cc1cTsWFvEnVQYhh4hPTnLNMU=";
+    hash = "sha256-KeskFVTZMxsFefbjnRBfrbS88Wt+2kwzboDziBsZJrY=";
   };
 
   strictDeps = true;
@@ -48,6 +50,7 @@ stdenv.mkDerivation rec {
     libSM
     libICE
     stb
+    openssl
   ];
 
   postPatch = ''
@@ -77,12 +80,12 @@ stdenv.mkDerivation rec {
       --prefix LD_LIBRARY_PATH : "${lib.strings.makeLibraryPath [libSM libICE]}"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/epoupon/lms";
     description = "Lightweight Music Server - Access your self-hosted music using a web interface";
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
     mainProgram = "lms";
-    maintainers = with maintainers; [ mksafavi ];
+    maintainers = with lib.maintainers; [ mksafavi ];
   };
 }
