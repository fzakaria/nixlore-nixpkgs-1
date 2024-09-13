From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nf-test: ensure makeWrapper is restricted to nativeBuildInputs
Date: Fri, 13 Sep 2024 09:00:54 +0000
Message-ID: <341532.patch.f75a55389b1d@nixpkgs.nixlore.dev>
In-Reply-To: <341532@nixpkgs.nixlore.dev>
References: <341532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341532/commits/f75a55389b1d193d4a439f1b644fddddcb107041
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not fix cross builds because not all dependencies can be built in cross,
but it fixes eval error: makeWrapper/makeShellWrapper must be in nativeBuildInputs.
---
 pkgs/by-name/nf/nf-test/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/nf/nf-test/package.nix b/pkgs/by-name/nf/nf-test/package.nix
index 81a5d52ee72b..ceea014962fa 100644
--- a/pkgs/by-name/nf/nf-test/package.nix
+++ b/pkgs/by-name/nf/nf-test/package.nix
@@ -18,14 +18,7 @@ stdenv.mkDerivation rec {
   };
   sourceRoot = ".";
 
-  buildInputs = [
-    makeWrapper
-  ];
-
-  nativeBuildInputs = [
-    nextflow
-  ];
-
+  nativeBuildInputs = [ makeWrapper ];
 
   installPhase = ''
     runHook preInstall
@@ -36,7 +29,7 @@ stdenv.mkDerivation rec {
     mkdir -p $out/bin
     makeWrapper ${openjdk11}/bin/java $out/bin/nf-test \
       --add-flags "-jar $out/share/nf-test/nf-test.jar" \
-      --prefix PATH : ${lib.makeBinPath nativeBuildInputs} \
+      --prefix PATH : ${lib.makeBinPath [ nextflow ]} \
 
     runHook postInstall
   '';
