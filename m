From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gbenchmark: use upstream flag for devendoring gtest
Date: Wed, 02 Oct 2024 12:53:50 +0000
Message-ID: <345924.patch.449f466945cc@nixpkgs.nixlore.dev>
In-Reply-To: <345924@nixpkgs.nixlore.dev>
References: <345924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345924/commits/449f466945ccedb675c6e8060f4a2b03ef9d4766
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gbenchmark/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/gbenchmark/default.nix b/pkgs/development/libraries/gbenchmark/default.nix
index f289e248513c..180ff455342e 100644
--- a/pkgs/development/libraries/gbenchmark/default.nix
+++ b/pkgs/development/libraries/gbenchmark/default.nix
@@ -20,7 +20,10 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ninja ];
 
+  checkInputs = [ gtest ];
+
   cmakeFlags = [
+    (lib.cmakeBool "BENCHMARK_USE_BUNDLED_GTEST" false)
     (lib.cmakeBool "BENCHMARK_ENABLE_WERROR" false)
   ];
 
@@ -34,11 +37,6 @@ stdenv.mkDerivation rec {
   # with Xcode, but we just work around it by silencing the warning.
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-c++17-attribute-extensions";
 
-  postPatch = ''
-    cp -r ${gtest.src} googletest
-    chmod -R u+w googletest
-  '';
-
   # Tests fail on 32-bit due to not enough precision
   doCheck = stdenv.hostPlatform.is64bit;
 
