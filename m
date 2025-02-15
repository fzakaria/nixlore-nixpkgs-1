From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove broken symlinks in android-ndk-toolchain
Date: Sat, 15 Feb 2025 01:16:01 +0000
Message-ID: <382182.patch.47304db205f2@nixpkgs.nixlore.dev>
In-Reply-To: <382182@nixpkgs.nixlore.dev>
References: <382182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382182/commits/47304db205f2d1884f7f185be7491549b94e7c5b
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index 9e743db9fcc5..ee9c6857afc3 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -133,9 +133,8 @@ rec {
           ln -sf $tool $(echo $tool | sed 's/llvm-//')
         done)
 
-      # handle last, as llvm-as is for llvm bytecode
-      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/${targetPrefix}as
-      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/as
+      ln -sf $out/bin/yasm $out/bin/${targetPrefix}as
+      ln -sf $out/bin/yasm $out/bin/as
 
       patchShebangs $out/bin
     '';
