From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] process-cpp: 3.0.1-unstable-2024-03-14 -> 3.0.2
Date: Mon, 19 Aug 2024 09:59:01 +0000
Message-ID: <335777.patch.b2306ddcb8e2@nixpkgs.nixlore.dev>
In-Reply-To: <335777@nixpkgs.nixlore.dev>
References: <335777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335777/commits/b2306ddcb8e2cf8d052f5cc57177203727d940d0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/process-cpp/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
index 2a04e385c325..8b6ac5676c43 100644
--- a/pkgs/by-name/pr/process-cpp/package.nix
+++ b/pkgs/by-name/pr/process-cpp/package.nix
@@ -2,7 +2,7 @@
 , stdenv
 , fetchFromGitLab
 , testers
-, unstableGitUpdater
+, gitUpdater
 , cmake
 , coreutils
 , boost
@@ -14,14 +14,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "process-cpp";
-  version = "3.0.1-unstable-2024-03-14";
+  version = "3.0.2";
 
   src = fetchFromGitLab {
     domain = "gitlab.com";
     owner = "ubports";
     repo = "development/core/lib-cpp/process-cpp";
-    rev = "7b0a829abcbcdd25d949e5f9e2c26bb985a58b31";
-    hash = "sha256-Az+lSJ7uVR4pAWvOeah5vFtIPb12eKp0nAFF1qsHZXA=";
+    rev = finalAttrs.version;
+    hash = "sha256-UCNmD5Ea2wnEwG9gkt88TaX0vfS4SCaIOPRMeNFx80Y=";
   };
 
   outputs = [
@@ -64,15 +64,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    updateScript = unstableGitUpdater { };
+    updateScript = gitUpdater { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Simple convenience library for handling processes in C++11";
     homepage = "https://gitlab.com/ubports/development/core/lib-cpp/process-cpp";
-    license = with licenses; [ gpl3Only lgpl3Only ];
-    maintainers = with maintainers; [ onny OPNA2608 ];
-    platforms = platforms.linux;
+    license = with lib.licenses; [ gpl3Only lgpl3Only ];
+    maintainers = with lib.maintainers; [ onny OPNA2608 ];
+    platforms = lib.platforms.linux;
     pkgConfigModules = [ "process-cpp" ];
   };
 })
