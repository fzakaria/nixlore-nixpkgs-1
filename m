From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] hentai-at-home: 1.6.3 -> 1.6.4
Date: Tue, 14 Jan 2025 05:37:58 +0000
Message-ID: <373641.patch.8a94d8b11262@nixpkgs.nixlore.dev>
In-Reply-To: <373641@nixpkgs.nixlore.dev>
References: <373641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373641/commits/8a94d8b112627bc48392658b3aebb5190b7836bf
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f5bd23e78a8eddcbf41417a5376f0fa53de1fbd1)
---
 pkgs/by-name/he/hentai-at-home/package.nix | 26 +++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/he/hentai-at-home/package.nix b/pkgs/by-name/he/hentai-at-home/package.nix
index 29809e10ab64..8563227ed7c9 100644
--- a/pkgs/by-name/he/hentai-at-home/package.nix
+++ b/pkgs/by-name/he/hentai-at-home/package.nix
@@ -2,24 +2,23 @@
   lib,
   stdenvNoCC,
   fetchzip,
-  jdk,
+  jdk_headless,
   makeWrapper,
   buildPackages,
-  jre_headless,
   javaOpts ? "-XX:+UseZGC",
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hentai-at-home";
-  version = "1.6.3";
+  version = "1.6.4";
 
   src = fetchzip {
     url = "https://repo.e-hentai.org/hath/HentaiAtHome_${finalAttrs.version}_src.zip";
-    hash = "sha512-kBB5mn9MwpkZ0z+Fl5ABs4YWBkXkMRcADYSAPkeifyhbYQQPOnijXKYZCkzE4UB3uQ1j6Kj6WnpO/4jquYEiOQ==";
+    hash = "sha512-dcHWZiU0ySLlEhZeK1n2T/dyO6Wk9eS7CpZRSfzY3KvHrPBthQnaFrarSopPXJan1+zWROu1pEff1WSr5+HO4Q==";
     stripRoot = false;
   };
 
   nativeBuildInputs = [
-    jdk
+    jdk_headless
     makeWrapper
   ];
 
@@ -28,24 +27,31 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     stdenvNoCC.buildPlatform.libc == "glibc"
   ) "${buildPackages.glibcLocales}/lib/locale/locale-archive";
 
-  buildPhase = ''
-    make all
-  '';
+  makeFlags = [ "all" ];
+  enableParallelBuilding = false;
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/share/java
     cp build/HentaiAtHome.jar $out/share/java
 
     mkdir -p $out/bin
-    makeWrapper ${jre_headless}/bin/java $out/bin/HentaiAtHome \
+    makeWrapper ${jdk_headless}/bin/java $out/bin/HentaiAtHome \
       --add-flags "${javaOpts} -jar $out/share/java/HentaiAtHome.jar"
+
+    runHook postInstall
   '';
 
   doInstallCheck = true;
   installCheckPhase = ''
+    runHook preInstallCheck
+
     pushd $(mktemp -d)
     $out/bin/HentaiAtHome
     popd
+
+    runHook postInstallCheck
   '';
 
   strictDeps = true;
@@ -56,6 +62,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = licenses.gpl3;
     maintainers = with maintainers; [ terrorjack ];
     mainProgram = "HentaiAtHome";
-    platforms = jdk.meta.platforms;
+    platforms = jdk_headless.meta.platforms;
   };
 })
