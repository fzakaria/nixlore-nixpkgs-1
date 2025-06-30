From: =?utf-8?q?Arcadio_Rubio_Garc=C3=ADa?= <arcadio@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] star: cleanup and enable all unix platforms
Date: Mon, 30 Jun 2025 05:00:09 +0000
Message-ID: <421164.patch.5c8ddb127ece@nixpkgs.nixlore.dev>
In-Reply-To: <421164@nixpkgs.nixlore.dev>
References: <421164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421164/commits/5c8ddb127eceed7cb333096626e53f204bb8bc0f
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/star/package.nix | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/st/star/package.nix b/pkgs/by-name/st/star/package.nix
index 82f7e35be438..5d55503cc947 100644
--- a/pkgs/by-name/st/star/package.nix
+++ b/pkgs/by-name/st/star/package.nix
@@ -4,7 +4,9 @@
   fetchFromGitHub,
   xxd,
   zlib,
-  llvmPackages
+  llvmPackages,
+  star,
+  testers,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,31 +22,46 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "${src.name}/source";
 
+  postPatch = ''
+    substituteInPlace Makefile --replace "-std=c++11" "-std=c++14"
+  '';
+
   nativeBuildInputs = [ xxd ];
 
   buildInputs = [ zlib ] ++ lib.optionals stdenv.isDarwin [ llvmPackages.openmp ];
 
+  enableParallelBuilding = true;
+
+  makeFlags =
+    lib.optionals stdenv.hostPlatform.isAarch64 [
+      "CXXFLAGS_SIMD="
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      "CPPFLAGS=-DSHM_NORESERVE=0"
+      "CXXFLAGS_EXTRA=-DSHM_NORESERVE=0"
+    ];
+
   buildFlags = [
     "STAR"
     "STARlong"
   ];
 
-  enableParallelBuilding = true;
-
   installPhase = ''
     runHook preInstall
     install -D STAR STARlong -t $out/bin
     runHook postInstall
   '';
 
+  passthru.tests.version = testers.testVersion {
+    package = star;
+    command = "STAR --version";
+  };
+
   meta = with lib; {
     description = "Spliced Transcripts Alignment to a Reference";
     homepage = "https://github.com/alexdobin/STAR";
     license = licenses.gpl3Plus;
-    platforms = [
-      "x86_64-linux"
-      "x86_64-darwin"
-    ];
+    platforms = platforms.unix;
     maintainers = [ maintainers.arcadio ];
   };
 }
