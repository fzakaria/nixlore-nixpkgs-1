From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] libimagequant: build with buildCAPIOnly
Date: Sun, 16 Mar 2025 23:26:19 +0000
Message-ID: <390528.patch.09b345227471@nixpkgs.nixlore.dev>
In-Reply-To: <390528@nixpkgs.nixlore.dev>
References: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528/commits/09b345227471194f3dbbc231f930beccf234ec80
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libimagequant/package.nix | 26 +++--------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/li/libimagequant/package.nix b/pkgs/by-name/li/libimagequant/package.nix
index d340ed1008d5..69197b4c8c86 100644
--- a/pkgs/by-name/li/libimagequant/package.nix
+++ b/pkgs/by-name/li/libimagequant/package.nix
@@ -1,15 +1,10 @@
 { lib
-, stdenv
 , fetchFromGitHub
-, rust
 , rustPlatform
-, cargo-c
 , python3
 
 # tests
-, testers
 , vips
-, libimagequant
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -32,28 +27,12 @@ rustPlatform.buildRustPackage rec {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
-  nativeBuildInputs = [ cargo-c ];
-
-  postBuild = ''
-    pushd imagequant-sys
-    ${rust.envVars.setEnv} cargo cbuild --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    popd
-  '';
-
-  postInstall = ''
-    pushd imagequant-sys
-    ${rust.envVars.setEnv} cargo cinstall --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    popd
-  '';
+  buildCAPIOnly = true;
+  cargoCFlags = [ "--package=imagequant-sys" ];
 
   passthru.tests = {
     inherit vips;
     inherit (python3.pkgs) pillow;
-
-    pkg-config = testers.hasPkgConfigModules {
-      package = libimagequant;
-      moduleNames = [ "imagequant" ];
-    };
   };
 
   meta = with lib; {
@@ -63,5 +42,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ ma9e ];
+    pkgConfigModules = [ "imagequant" ];
   };
 }
