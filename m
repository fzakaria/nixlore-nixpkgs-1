From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libdovi: build with buildCAPIOnly
Date: Sun, 16 Mar 2025 23:26:18 +0000
Message-ID: <390528.patch.c5c927c8c3f0@nixpkgs.nixlore.dev>
In-Reply-To: <390528@nixpkgs.nixlore.dev>
References: <390528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390528/commits/c5c927c8c3f0f8f9238cfeb925cedb1a1fd69030
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdovi/package.nix | 26 +++-----------------------
 1 file changed, 3 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/li/libdovi/package.nix b/pkgs/by-name/li/libdovi/package.nix
index 055c90f7d9c4..cd7f0cda8209 100644
--- a/pkgs/by-name/li/libdovi/package.nix
+++ b/pkgs/by-name/li/libdovi/package.nix
@@ -2,9 +2,6 @@
   lib,
   rustPlatform,
   fetchCrate,
-  cargo-c,
-  rust,
-  stdenv,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -19,34 +16,17 @@ rustPlatform.buildRustPackage rec {
 
   cargoLock.lockFile = ./Cargo.lock;
 
+  buildCAPIOnly = true;
+
   postPatch = ''
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
-  nativeBuildInputs = [ cargo-c ];
-
-  buildPhase = ''
-    runHook preBuild
-    ${rust.envVars.setEnv} cargo cbuild -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    ${rust.envVars.setEnv} cargo cinstall -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postInstall
-  '';
-
-  checkPhase = ''
-    runHook preCheck
-    ${rust.envVars.setEnv} cargo ctest -j $NIX_BUILD_CORES --release --frozen --prefix=${placeholder "out"} --target ${stdenv.hostPlatform.rust.rustcTarget}
-    runHook postCheck
-  '';
-
   meta = with lib; {
     description = "C library for Dolby Vision metadata parsing and writing";
     homepage = "https://crates.io/crates/dolby_vision";
     license = licenses.mit;
     maintainers = with maintainers; [ kranzes ];
+    pkgConfigModules = [ "dovi" ];
   };
 }
