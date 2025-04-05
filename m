From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] levmar: fix build on darwin
Date: Sat, 05 Apr 2025 11:11:30 +0000
Message-ID: <396295.patch.070969a90ff8@nixpkgs.nixlore.dev>
In-Reply-To: <396295@nixpkgs.nixlore.dev>
References: <396295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396295/commits/070969a90ff86455531bf038fc674539963ea662
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/levmar/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/le/levmar/package.nix b/pkgs/by-name/le/levmar/package.nix
index 441ca6c04894..ac7879f74087 100644
--- a/pkgs/by-name/le/levmar/package.nix
+++ b/pkgs/by-name/le/levmar/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace levmar.h --replace-fail "define HAVE_LAPACK" "undef HAVE_LAPACK"
     sed -i 's/LAPACKLIBS=.*/LAPACKLIBS=/' Makefile
     substituteInPlace Makefile --replace-fail "gcc" "${stdenv.cc.targetPrefix}cc"
+  ''
+  + lib.optionalString stdenv.cc.isClang ''
+    substituteInPlace compiler.h \
+      --replace-fail "#define LM_FINITE finite // ICC, GCC" \
+                     "#define LM_FINITE isfinite // ICC, GCC"
   '';
 
   installPhase = ''
