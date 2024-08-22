From: "PERARD-G N." <MadMcCrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] hashlink: add haxelib library to output (#257628)
Date: Thu, 22 Aug 2024 10:51:42 +0000
Message-ID: <336519.patch.7a17a035e348@nixpkgs.nixlore.dev>
In-Reply-To: <336519@nixpkgs.nixlore.dev>
References: <336519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336519/commits/7a17a035e348d7ad7e427043796d2ce72b4bae62
X-GitHub-Login: RCoeurjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/interpreters/hashlink/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
index 2c8da6002894..f017e1a43c86 100644
--- a/pkgs/development/interpreters/hashlink/default.nix
+++ b/pkgs/development/interpreters/hashlink/default.nix
@@ -44,6 +44,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ getconf ];
 
+  # append default installPhase with library install for haxe
+  postInstall = let
+    haxelibPath = "$out/lib/haxe/hashlink/${lib.replaceStrings [ "." ] [ "," ] version}";
+  in ''
+    mkdir -p "${haxelibPath}"
+    echo -n "${version}" > "${haxelibPath}/../.current"
+    cp -r other/haxelib/* "${haxelibPath}"
+  '';
+
   postFixup = lib.optionalString stdenv.isDarwin ''
     install_name_tool -change libhl.dylib $out/lib/libhl.dylib $out/bin/hl
   '';
