From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jextract 2024-03-13 -> 2025-01-22 (JDK 23)
Date: Fri, 21 Feb 2025 19:53:33 +0000
Message-ID: <384028.patch.4e0a1d36bbda@nixpkgs.nixlore.dev>
In-Reply-To: <384028@nixpkgs.nixlore.dev>
References: <384028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384028/commits/4e0a1d36bbda831c24a3558e062c7d73ffb3deb0
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to the working JDK 23-based build from upstream.
Fix the `jdk_home` Gradle flag to match upstream.
Remove `broken = true`
---
 pkgs/by-name/je/jextract/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/je/jextract/package.nix b/pkgs/by-name/je/jextract/package.nix
index 65c28acc2e4c..4cd2aca40317 100644
--- a/pkgs/by-name/je/jextract/package.nix
+++ b/pkgs/by-name/je/jextract/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "jextract";
-  version = "unstable-2024-03-13";
+  version = "unstable-2025-01-22";
 
   src = fetchFromGitHub {
     owner = "openjdk";
     repo = "jextract";
-    rev = "b9ec8879cff052b463237fdd76382b3a5cd8ff2b";
-    hash = "sha256-+4AM8pzXPIO/CS3+Rd/jJf2xDvAo7K7FRyNE8rXvk5U=";
+    rev = "7ed79ecdf678db804f40b3494b6f1dafa760c808";
+    hash = "sha256-GfMnCjP9t0B1xufAWAeVtcO26WPdmLDPB2b4dvRxEyk=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
 
   gradleFlags = [
     "-Pllvm_home=${lib.getLib llvmPackages.libclang}"
-    "-Pjdk22_home=${jdk23}"
+    "-Pjdk_home=${jdk23}"
   ];
 
   doCheck = true;
@@ -53,7 +53,5 @@ stdenv.mkDerivation {
       jlesquembre
       sharzy
     ];
-    # Not yet updated for JDK 23
-    broken = true;
   };
 }
