From: "fzdslr-nw" <fzdslr@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x264: fix loongarch64-linux build
Date: Tue, 29 Apr 2025 10:47:18 +0000
Message-ID: <402795.patch.5a095ca9a24f@nixpkgs.nixlore.dev>
In-Reply-To: <402795@nixpkgs.nixlore.dev>
References: <402795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402795/commits/5a095ca9a24fa70f166cadd6143389848062f28f
X-GitHub-Login: FZDSLR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x264/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/x2/x264/package.nix b/pkgs/by-name/x2/x264/package.nix
index 48852d9215b0..7e209794f89b 100644
--- a/pkgs/by-name/x2/x264/package.nix
+++ b/pkgs/by-name/x2/x264/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
       # `AS' is set to the binutils assembler, but we need nasm
       unset AS
     ''
-    + lib.optionalString stdenv.hostPlatform.isAarch ''
+    + lib.optionalString (stdenv.hostPlatform.isAarch || stdenv.hostPlatform.isLoongArch64) ''
       export AS=$CC
     '';
 
