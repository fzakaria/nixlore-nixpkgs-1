From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xeus-cling: use llvm from cling
Date: Fri, 26 Jan 2024 12:00:04 +0000
Message-ID: <283989.patch.09a88c1c9cf4@nixpkgs.nixlore.dev>
In-Reply-To: <283989@nixpkgs.nixlore.dev>
References: <283989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283989/commits/09a88c1c9cf42224c1903efb71a71c848351bf48
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jupyter-kernels/xeus-cling/xeus-cling.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
index f223043ca3b6..f735d37808b9 100644
--- a/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
+++ b/pkgs/applications/editors/jupyter-kernels/xeus-cling/xeus-cling.nix
@@ -1,11 +1,8 @@
 { lib
-, callPackage
 , clangStdenv
 , cmake
 , fetchFromGitHub
-, gcc
-, git
-, llvmPackages_9
+, fetchpatch
 # Libraries
 , argparse
 , cling
@@ -52,6 +49,11 @@ clangStdenv.mkDerivation rec {
   patches = [
     ./0001-Fix-bug-in-extract_filename.patch
     ./0002-Don-t-pass-extra-includes-configure-this-with-flags.patch
+    (fetchpatch {
+      name = "0002-Use-llvm-from-cling.patch";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/0002-Use-llvm-from-cling.patch?h=xeus-cling&id=294d0aa6648c0f8a95fd0435c993130627059934";
+      hash = "sha256-z3KUYMEc4RqLwzbb4hC9qBRBYsB1jtLIRt8fWb3zj5k=";
+    })
   ];
 
   nativeBuildInputs = [ cmake ];
@@ -60,7 +62,6 @@ clangStdenv.mkDerivation rec {
     cling.unwrapped
     cppzmq
     libuuid
-    llvmPackages_9.llvm
     ncurses
     openssl
     pugixml
