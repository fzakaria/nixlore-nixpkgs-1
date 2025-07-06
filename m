From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] networkminer: refactor
Date: Sun, 06 Jul 2025 08:15:31 +0000
Message-ID: <422877.patch.101ba273c7d8@nixpkgs.nixlore.dev>
In-Reply-To: <422877@nixpkgs.nixlore.dev>
References: <422877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422877/commits/101ba273c7d8cc4ce05037c56085e7419aa27e73
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkminer/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ne/networkminer/package.nix b/pkgs/by-name/ne/networkminer/package.nix
index fae42a2cfdca..855dca0ca6c7 100644
--- a/pkgs/by-name/ne/networkminer/package.nix
+++ b/pkgs/by-name/ne/networkminer/package.nix
@@ -1,13 +1,13 @@
 {
   lib,
   buildDotnetModule,
-  fetchurl,
-  unzip,
+  fetchzip,
   dos2unix,
   msbuild,
   mono,
   dotnetCorePackages,
 }:
+
 buildDotnetModule rec {
   pname = "networkminer";
   version = "3.0";
@@ -16,18 +16,17 @@ buildDotnetModule rec {
     let
       version' = lib.replaceString "." "-" version;
     in
-    fetchurl {
+    fetchzip {
       # Upstream does not provide versioned releases, a mirror has been uploaded
       # to archive.org
       # Non-versioned download link can be found on https://www.netresec.com/?page=NetworkMinerSourceCode
       url = "https://archive.org/download/network-miner-${version'}-source/NetworkMiner_${version'}_source.zip";
-      hash = "sha256-I5VtpfmlYO0+K1WtwouP0lzJptpE0sHn5JeCBTnXdio=";
+      hash = "sha256-BdjSsFSpt3U7IUurY1dmprzq8wNdPNZyXGKeIGETr7Q=";
     };
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
 
   nativeBuildInputs = [
-    unzip
     dos2unix
     msbuild
   ];
@@ -56,7 +55,7 @@ buildDotnetModule rec {
 
     mkdir -p $out/bin $out/share
     cp -r NetworkMiner/bin/Release $out/share/NetworkMiner
-    makeWrapper ${mono}/bin/mono $out/bin/NetworkMiner \
+    makeWrapper ${lib.getExe mono} $out/bin/NetworkMiner \
       --add-flags "$out/share/NetworkMiner/NetworkMiner.exe" \
       --add-flags "--noupdatecheck"
 
@@ -68,12 +67,12 @@ buildDotnetModule rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Open Source Network Forensic Analysis Tool (NFAT)";
     homepage = "https://www.netresec.com/?page=NetworkMiner";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ emilytrau ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ emilytrau ];
+    platforms = lib.platforms.linux;
     mainProgram = "NetworkMiner";
   };
 }
