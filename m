From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] faust2: pin LLVM 18
Date: Wed, 04 Dec 2024 21:21:17 +0000
Message-ID: <361878.patch.f75a3631e493@nixpkgs.nixlore.dev>
In-Reply-To: <361878@nixpkgs.nixlore.dev>
References: <361878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361878/commits/f75a3631e493f1bf53a682b2217994f12b337397
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks with newer versions
---
 pkgs/applications/audio/faust/faust2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/faust/faust2.nix b/pkgs/applications/audio/faust/faust2.nix
index c1c6fb225c3e..a178dac8b47f 100644
--- a/pkgs/applications/audio/faust/faust2.nix
+++ b/pkgs/applications/audio/faust/faust2.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   pkg-config,
   cmake,
-  llvm,
+  llvm_18,  # does not build with 19+ due to API changes
   emscripten,
   openssl,
   libsndfile,
@@ -64,7 +64,7 @@ let
         which
       ];
       buildInputs = [
-        llvm
+        llvm_18
         emscripten
         openssl
         libsndfile
