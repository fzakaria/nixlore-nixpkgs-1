From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tk-{8_5,8_6,9_0}: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:54:05 +0000
Message-ID: <370999.patch.f43d8aed31ce@nixpkgs.nixlore.dev>
In-Reply-To: <370999@nixpkgs.nixlore.dev>
References: <370999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370999/commits/f43d8aed31cefa4049bd8c49f5e6c7a561597c5d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tk/generic.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index dfe14f22ec45..9374a045c054 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -1,5 +1,5 @@
 { stdenv, lib, src, pkg-config, tcl, libXft, zip, zlib, patches ? []
-, enableAqua ? stdenv.hostPlatform.isDarwin, darwin
+, enableAqua ? stdenv.hostPlatform.isDarwin
 , ... }:
 
 tcl.mkTclDerivation {
@@ -21,10 +21,6 @@ tcl.mkTclDerivation {
     for file in $(find library/demos/. -type f ! -name "*.*"); do
       substituteInPlace $file --replace "exec wish" "exec $out/bin/wish"
     done
-  ''
-  + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11") ''
-    substituteInPlace unix/configure* \
-      --replace-fail " -weak_framework UniformTypeIdentifiers" ""
   '';
 
   postInstall = ''
@@ -62,11 +58,7 @@ tcl.mkTclDerivation {
 
   propagatedBuildInputs = [
     libXft
-  ] ++ lib.optionals enableAqua ([
-    darwin.apple_sdk.frameworks.Cocoa
-  ] ++ lib.optionals (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") [
-    darwin.apple_sdk.frameworks.UniformTypeIdentifiers
-  ]);
+  ];
 
   enableParallelBuilding = true;
 
