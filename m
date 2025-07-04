From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] assimp: modernize
Date: Fri, 04 Jul 2025 09:30:20 +0000
Message-ID: <422357.patch.27661a1142ba@nixpkgs.nixlore.dev>
In-Reply-To: <422357@nixpkgs.nixlore.dev>
References: <422357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422357/commits/27661a1142bada4e445b65c239ba3ca743a3cd22
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/assimp/package.nix | 36 +++++++++++++++++++++++-------
 1 file changed, 28 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/assimp/package.nix b/pkgs/by-name/as/assimp/package.nix
index ce40511fb1e2..0fabfe97b2c2 100644
--- a/pkgs/by-name/as/assimp/package.nix
+++ b/pkgs/by-name/as/assimp/package.nix
@@ -4,9 +4,10 @@
   fetchFromGitHub,
   cmake,
   zlib,
+  nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "assimp";
   version = "6.0.2";
   outputs = [
@@ -18,23 +19,42 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "assimp";
     repo = "assimp";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-ixtqK+3iiL17GEbEVHz5S6+gJDDQP7bVuSfRMJMGEOY=";
   };
 
   nativeBuildInputs = [ cmake ];
+
   buildInputs = [
     zlib
   ];
 
-  cmakeFlags = [ "-DASSIMP_BUILD_ASSIMP_TOOLS=ON" ];
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    (lib.cmakeBool "ASSIMP_BUILD_ASSIMP_TOOLS" true)
+  ];
+
+  # Some matrix tests fail on non-86_64-linux:
+  # https://github.com/assimp/assimp/issues/6246
+  # https://github.com/assimp/assimp/issues/6247
+  doCheck = !(stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86_64);
+  checkPhase = ''
+    runHook preCheck
+    bin/unit
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
+    changelog = "https://github.com/assimp/assimp/releases/tag/${finalAttrs.src.tag}";
     description = "Library to import various 3D model formats";
     mainProgram = "assimp";
     homepage = "https://www.assimp.org/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ehmry ];
-    platforms = platforms.linux ++ platforms.darwin;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ ehmry ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
-}
+})
