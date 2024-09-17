From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] jextract: pin JDK 23, mark as broken
Date: Tue, 17 Sep 2024 21:39:51 +0000
Message-ID: <342653.patch.81c3d76c5e0c@nixpkgs.nixlore.dev>
In-Reply-To: <342653@nixpkgs.nixlore.dev>
References: <342653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342653/commits/81c3d76c5e0ce4dd9114201fde504798d96da685
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jextract/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/je/jextract/package.nix b/pkgs/by-name/je/jextract/package.nix
index 891eac01ae79..c6fd96de393a 100644
--- a/pkgs/by-name/je/jextract/package.nix
+++ b/pkgs/by-name/je/jextract/package.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , makeBinaryWrapper
 , gradle
-, jdk22
+, jdk23
 , llvmPackages
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   gradleFlags = [
     "-Pllvm_home=${llvmPackages.libclang.lib}"
-    "-Pjdk22_home=${jdk22}"
+    "-Pjdk22_home=${jdk23}"
   ];
 
   doCheck = true;
@@ -46,8 +46,10 @@ stdenv.mkDerivation {
     description = "Tool which mechanically generates Java bindings from a native library headers";
     mainProgram = "jextract";
     homepage = "https://github.com/openjdk/jextract";
-    platforms = jdk22.meta.platforms;
+    platforms = jdk23.meta.platforms;
     license = licenses.gpl2Only;
     maintainers = with maintainers; [ jlesquembre sharzy ];
+    # Not yet updated for JDK 23
+    broken = true;
   };
 }
