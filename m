From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] famistudio: move to finalAttrs
Date: Fri, 20 Dec 2024 12:59:45 +0000
Message-ID: <366804.patch.ae97e9612f8f@nixpkgs.nixlore.dev>
In-Reply-To: <366804@nixpkgs.nixlore.dev>
References: <366804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366804/commits/ae97e9612f8faf83bb727da66e87ca2a1f8c7e6b
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/famistudio/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fa/famistudio/package.nix b/pkgs/by-name/fa/famistudio/package.nix
index 0dc7fc256436..9961002befab 100644
--- a/pkgs/by-name/fa/famistudio/package.nix
+++ b/pkgs/by-name/fa/famistudio/package.nix
@@ -24,14 +24,14 @@ let
     else
       throw "Don't know how to build FamiStudio for ${stdenv.hostPlatform.system}";
 in
-buildDotnetModule rec {
+buildDotnetModule (finalAttrs: {
   pname = "famistudio";
   version = "4.2.1";
 
   src = fetchFromGitHub {
     owner = "BleuBleu";
     repo = "FamiStudio";
-    rev = "refs/tags/${version}";
+    rev = "refs/tags/${finalAttrs.version}";
     hash = "sha256-WYy/6cWQg3Ayok/eAdnvlWAvdcuhy/sdlWOVvaYcPkc=";
   };
 
@@ -43,8 +43,8 @@ buildDotnetModule rec {
         callPackage ./build-native-wrapper.nix (
           args
           // {
-            inherit version src;
-            sourceRoot = "${src.name}/ThirdParty/${args.depname}";
+            inherit (finalAttrs) version src;
+            sourceRoot = "${finalAttrs.src.name}/ThirdParty/${args.depname}";
           }
         );
       nativeWrapperToReplaceFormat =
@@ -117,10 +117,10 @@ buildDotnetModule rec {
       rm FamiStudio/*.{dll,dylib,so*}
 
       # Replace copying of vendored prebuilt native libraries with copying of our native libraries
-      substituteInPlace ${projectFile} ${libraryReplaceArgs}
+      substituteInPlace ${finalAttrs.projectFile} ${libraryReplaceArgs}
 
       # Un-hardcode target platform if set
-      sed -i -e '/PlatformTarget/d' ${projectFile}
+      sed -i -e '/PlatformTarget/d' ${finalAttrs.projectFile}
 
       # Don't require a special name to be preserved, our OpenAL isn't 32-bit
       substituteInPlace FamiStudio/Source/AudioStreams/OpenALStream.cs \
@@ -168,4 +168,4 @@ buildDotnetModule rec {
     platforms = lib.platforms.unix;
     mainProgram = "FamiStudio";
   };
-}
+})
