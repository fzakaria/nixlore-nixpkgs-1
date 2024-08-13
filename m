From: "Vonixxx" <vonixxxwork@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] search: init at 1.0
Date: Tue, 13 Aug 2024 11:21:25 +0000
Message-ID: <334362.patch.a37a1588bff2@nixpkgs.nixlore.dev>
In-Reply-To: <334362@nixpkgs.nixlore.dev>
References: <334362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334362/commits/a37a1588bff2cf7d62c1bdea018ad4698f04671a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/search/package.nix | 32 +++++++++++++-----------------
 1 file changed, 14 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/se/search/package.nix b/pkgs/by-name/se/search/package.nix
index f439abf71b9c..4466610e623c 100644
--- a/pkgs/by-name/se/search/package.nix
+++ b/pkgs/by-name/se/search/package.nix
@@ -10,18 +10,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   version = "V1.0";
-  pname   = "search";
+  pname = "search";
 
   src = fetchFromGitHub {
-    repo  = "Search";
+    repo = "Search";
     owner = "Vonixxx";
-    rev   = finalAttrs.version;
-    hash  = "sha256-VIxdF3+/3CjPw/L/e44oEDvZ8uPUpXcq8RPo4Eidn7M=";
+    rev = finalAttrs.version;
+    hash = "sha256-VIxdF3+/3CjPw/L/e44oEDvZ8uPUpXcq8RPo4Eidn7M=";
   };
 
-  nativeBuildInputs = [
-    makeBinaryWrapper
-  ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   buildInputs = [
     odin
@@ -30,24 +28,24 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-     patchShebangs build.sh
+    patchShebangs build.sh
   '';
 
   buildPhase = ''
-     runHook preBuild
+    runHook preBuild
 
-     ./build.sh
+    ./build.sh
 
-     runHook postBuild
+    runHook postBuild
   '';
 
   installPhase = ''
-     runHook preInstall
+    runHook preInstall
 
-     install -Dm755 search $out/bin/search
-     wrapProgram $out/bin/search --set-default ODIN_ROOT ${odin}/share
+    install -Dm755 search $out/bin/search
+    wrapProgram $out/bin/search --set-default ODIN_ROOT ${odin}/share
 
-     runHook postInstall
+    runHook postInstall
   '';
 
   meta = {
@@ -55,9 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "A Simple Search Utility";
     homepage = "https://github.com/Vonixxx/Search";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      vonixxx
-    ];
+    maintainers = with lib.maintainers; [ vonixxx ];
     mainProgram = "search";
   };
 })
