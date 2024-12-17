From: "Troels Henriksen" <athas@sigkill.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adolc: add --enable-sparse to configureFlags
Date: Tue, 17 Dec 2024 12:05:25 +0000
Message-ID: <365886.patch.4329adeac6f2@nixpkgs.nixlore.dev>
In-Reply-To: <365886@nixpkgs.nixlore.dev>
References: <365886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365886/commits/4329adeac6f270d9c546ce26ebc1bf7a32ecb658
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adolc/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adolc/package.nix b/pkgs/by-name/ad/adolc/package.nix
index 31955562a767..96ac820471a2 100644
--- a/pkgs/by-name/ad/adolc/package.nix
+++ b/pkgs/by-name/ad/adolc/package.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-oU229SuOl/gHoRT8kiWfd5XFiByjeypgdVWFLMYFHfA=";
   };
 
-  configureFlags = [ "--with-openmp-flag=-fopenmp" ];
+  configureFlags = [
+    "--with-openmp-flag=-fopenmp"
+    "--enable-sparse"
+  ];
 
   buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp;
 
