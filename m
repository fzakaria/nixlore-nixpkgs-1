From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/71] firestarter: switch from addOpenGLRunpath to autoAddDriverRunpath
Date: Tue, 23 Apr 2024 03:55:14 +0000
Message-ID: <306172.patch.7b2ee44a315a@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/7b2ee44a315a0987a73c6b47c50a5b560dd48d4d
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/firestarter/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/firestarter/default.nix b/pkgs/applications/misc/firestarter/default.nix
index 30d73bf1d52c..79fd1abd6b4b 100644
--- a/pkgs/applications/misc/firestarter/default.nix
+++ b/pkgs/applications/misc/firestarter/default.nix
@@ -2,7 +2,7 @@
 , lib
 , fetchFromGitHub
 , fetchzip
-, addDriverRunpath
+, autoAddDriverRunpath
 , cmake
 , glibc_multi
 , glibc
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     git
     pkg-config
   ] ++ lib.optionals withCuda [
-    addDriverRunpath
+    autoAddDriverRunpath
   ];
 
   buildInputs = [ hwloc ] ++ (if withCuda then
@@ -94,10 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postFixup = lib.optionalString withCuda ''
-    addDriverRunpath $out/bin/FIRESTARTER_CUDA
-  '';
-
   meta = with lib; {
     broken = (stdenv.isLinux && stdenv.isAarch64);
     homepage = "https://tu-dresden.de/zih/forschung/projekte/firestarter";
