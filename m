From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.v86d: small improvements
Date: Wed, 14 May 2025 21:35:52 +0000
Message-ID: <407173.patch.16dc84994e74@nixpkgs.nixlore.dev>
In-Reply-To: <407173@nixpkgs.nixlore.dev>
References: <407173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407173/commits/16dc84994e7450d24acdbfd7e920129f4fb10e83
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- use `tag` in `src`
- specify phase hooks
- remove `with lib;` in `meta`
---
 pkgs/os-specific/linux/v86d/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/v86d/default.nix b/pkgs/os-specific/linux/v86d/default.nix
index f9c1ccddb232..eb80c0d9cdb7 100644
--- a/pkgs/os-specific/linux/v86d/default.nix
+++ b/pkgs/os-specific/linux/v86d/default.nix
@@ -16,11 +16,11 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "mjanusz";
     repo = "v86d";
-    rev = "v86d-${pversion}";
+    tag = "v86d-${pversion}";
     hash = "sha256-95LRzVbO/DyddmPwQNNQ290tasCGoQk7FDHlst6LkbA=";
   };
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs configure
   '';
 
@@ -40,17 +40,21 @@ stdenv.mkDerivation {
   ];
 
   configurePhase = ''
+    runHook preConfigure
+
     ./configure $configureFlags
+
+    runHook postConfigure
   '';
 
   buildInputs = [ klibc ];
 
-  meta = with lib; {
+  meta = {
     description = "Daemon to run x86 code in an emulated environment";
     mainProgram = "v86d";
     homepage = "https://github.com/mjanusz/v86d";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ codyopel ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ codyopel ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
