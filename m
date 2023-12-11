From: "RegEM" <RegEM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] testcommitt2
Date: Mon, 11 Dec 2023 03:41:42 +0000
Message-ID: <273472.patch.536e2aa12713@nixpkgs.nixlore.dev>
In-Reply-To: <273472@nixpkgs.nixlore.dev>
References: <273472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273472/commits/536e2aa127135db8cea0917262e6869d9b5ef968
X-GitHub-Login: RegEM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fftw/default.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
index d8a944a6dfd6..a5c2469c5bdb 100644
--- a/pkgs/development/libraries/fftw/default.nix
+++ b/pkgs/development/libraries/fftw/default.nix
@@ -29,7 +29,25 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional withDoc "info"; # it's dev-doc only
   outputBin = "dev"; # fftw-wisdom
 
+  cmakeFlags = []
+    ++ stdenv.lib.optional (!enableSharedLibs) "-DBUILD_SHARED_LIBS=ON"
+    ++ stdenv.lib.optional (!doCheck) "-DBUILD_TESTS=OFF";
+#    ++ stdenv.lib.optional (!doCheck) "-DBUILD_TESTING=OFF";
+    ++ stdenv.lib.optional (!doCheck) "-DENABLE_THREADS=ON";
+    ++ stdenv.lib.optional (!doCheck) "-DENABLE_FLOAT=OFF";
+    ++ stdenv.lib.optional (!doCheck) "-DENABLE_LONG_DOUBLE=ON"
+    ++ stdenv.lib.optional (!doCheck) "-DENABLE_QUAD_PRECISION=OFF"
+
+#    ++ stdenv.lib.optional enableCfp "-DBUILD_CFP=ON"
+#    ++ stdenv.lib.optional enableZforp "-DBUILD_ZFORP=ON"
+#    ++ stdenv.lib.optional enableZFPy "-DBUILD_ZFPY=ON"
+#    ++ stdenv.lib.optional (!enableUtilities) "-DBUILD_UTILITIES=OFF" # Default on
+#    ++ stdenv.lib.optional enableExamples "-DBUILD_EXAMPLES=ON"
+#    ++ stdenv.lib.optional (!enableTestingSmall) "-DBUILD_TESTING_SMALL=OFF" # Default on
+#    ++ stdenv.lib.optional enableTestingLarge "-DBUILD_TESTING_LARGE=ON"
+
   nativeBuildInputs = [ cmake gfortran ];
+    ++ stdenv.lib.optional;
 
   buildInputs = lib.optionals stdenv.cc.isClang [
     # TODO: This may mismatch the LLVM version sin the stdenv, see #79818.
