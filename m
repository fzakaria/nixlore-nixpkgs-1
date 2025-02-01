From: "lyranico" <lyranico@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bililiverecorder:2.13.0 -> 2.14.0
Date: Sat, 01 Feb 2025 01:27:51 +0000
Message-ID: <378399.patch.21f00a116895@nixpkgs.nixlore.dev>
In-Reply-To: <378399@nixpkgs.nixlore.dev>
References: <378399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378399/commits/21f00a11689540803e6e14aa3545948d0ab9d50a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bililiverecorder/package.nix | 51 +++++++++-----------
 1 file changed, 24 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/bi/bililiverecorder/package.nix b/pkgs/by-name/bi/bililiverecorder/package.nix
index af7b1b432a36..0e22f5a9cc99 100644
--- a/pkgs/by-name/bi/bililiverecorder/package.nix
+++ b/pkgs/by-name/bi/bililiverecorder/package.nix
@@ -1,29 +1,27 @@
-{ lib
-, stdenv
-, fetchzip
-, makeWrapper
-, dotnetCorePackages
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  dotnetCorePackages,
 }:
 
 let
-  pname = "bililiverecorder";
-
-  dotnet = with dotnetCorePackages; combinePackages [
-    runtime_6_0-bin
-    aspnetcore_6_0-bin
-  ];
-
-  version = "2.13.0";
-  hash = "sha256-4OQ2gut/eLk4CXRN5E3Z8XobXsT3bSmtmJEcHzHcz/0=";
-
+  dotnet =
+    with dotnetCorePackages;
+    combinePackages [
+      runtime_8_0-bin
+      aspnetcore_8_0-bin
+    ];
 in
-stdenv.mkDerivation {
-  inherit pname version;
+stdenv.mkDerivation rec {
+  pname = "bililiverecorder";
+  version = "2.14.0";
 
   src = fetchzip {
     url = "https://github.com/BililiveRecorder/BililiveRecorder/releases/download/v${version}/BililiveRecorder-CLI-any.zip";
+    hash = "sha256-CCaLNXX8VmnYZ45t1R12VVCuh5NjLS8HgjsALhKqyHs=";
     stripRoot = false;
-    inherit hash;
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -31,22 +29,21 @@ stdenv.mkDerivation {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/{bin,share/${pname}-${version}}
-    cp -r * $out/share/${pname}-${version}/.
-
-    makeWrapper "${dotnet}/bin/dotnet" $out/bin/BililiveRecorder \
-      --add-flags "$out/share/${pname}-${version}/BililiveRecorder.Cli.dll"
+    mkdir -p $out/{bin,lib}
+    cp -r . $out/lib/bililiverecorder
+    makeWrapper ${dotnet}/bin/dotnet $out/bin/BililiveRecorder \
+      --add-flags $out/lib/bililiverecorder/BililiveRecorder.Cli.dll
 
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Convenient free open source bilibili live recording tool";
     homepage = "https://rec.danmuji.org/";
     changelog = "https://github.com/BililiveRecorder/BililiveRecorder/releases/tag/${version}";
     mainProgram = "BililiveRecorder";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ zaldnoay ];
-    platforms = platforms.unix;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ zaldnoay ];
+    platforms = lib.platforms.unix;
   };
 }
