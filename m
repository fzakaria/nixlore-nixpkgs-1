From: "nayeko" <196556004+nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bililiverecorder:2.13.0 -> 2.15.1
Date: Sat, 15 Feb 2025 18:11:51 +0000
Message-ID: <382381.patch.0f72ce72b4ed@nixpkgs.nixlore.dev>
In-Reply-To: <382381@nixpkgs.nixlore.dev>
References: <382381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382381/commits/0f72ce72b4ed1014718d58bcb94e66d7c1148a01
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bililiverecorder/package.nix | 26 ++++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/bi/bililiverecorder/package.nix b/pkgs/by-name/bi/bililiverecorder/package.nix
index 244d54640f35..a48c7a45ec4b 100644
--- a/pkgs/by-name/bi/bililiverecorder/package.nix
+++ b/pkgs/by-name/bi/bililiverecorder/package.nix
@@ -7,26 +7,21 @@
 }:
 
 let
-  pname = "bililiverecorder";
-
   dotnet =
     with dotnetCorePackages;
     combinePackages [
-      runtime_6_0-bin
-      aspnetcore_6_0-bin
+      runtime_8_0-bin
+      aspnetcore_8_0-bin
     ];
-
-  version = "2.13.0";
-  hash = "sha256-4OQ2gut/eLk4CXRN5E3Z8XobXsT3bSmtmJEcHzHcz/0=";
-
 in
-stdenv.mkDerivation {
-  inherit pname version;
+stdenv.mkDerivation rec {
+  pname = "bililiverecorder";
+  version = "2.15.1";
 
   src = fetchzip {
     url = "https://github.com/BililiveRecorder/BililiveRecorder/releases/download/v${version}/BililiveRecorder-CLI-any.zip";
+    hash = "sha256-ugzFiuLe+Al3aRvEM3D4kqnaFrFR4Pr95UlEg0VGvvU=";
     stripRoot = false;
-    inherit hash;
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -34,11 +29,10 @@ stdenv.mkDerivation {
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
