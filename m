From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] root5, maude: use clang 8 for clang stdenvs
Date: Wed, 22 Nov 2023 16:33:39 +0000
Message-ID: <269236.patch.cc14048c1ea6@nixpkgs.nixlore.dev>
In-Reply-To: <269236@nixpkgs.nixlore.dev>
References: <269236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269236/commits/cc14048c1ea6e7c2612cafc0f6f41ea5dffbba25
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1171a50e5c1a..9ba1bb2643cc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17748,7 +17748,7 @@ with pkgs;
   ### End of CuboCore
 
   maude = callPackage ../development/interpreters/maude {
-    stdenv = if stdenv.cc.isClang then llvmPackages_7.stdenv else stdenv;
+    stdenv = if stdenv.cc.isClang then llvmPackages_8.stdenv else stdenv;
   };
 
   me_cleaner = callPackage ../tools/misc/me_cleaner { };
@@ -40010,7 +40010,7 @@ with pkgs;
 
   root5 = lowPrio (callPackage ../applications/science/misc/root/5.nix {
     inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
-    stdenv = if stdenv.cc.isClang then llvmPackages_7.stdenv else stdenv;
+    stdenv = if stdenv.cc.isClang then llvmPackages_6.stdenv else stdenv;
   });
 
   rinetd = callPackage ../servers/rinetd { };
