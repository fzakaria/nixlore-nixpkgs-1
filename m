From: "Dmitry Ivankov" <boltzmannrain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] some lib.fakeHash -> real hash
Date: Thu, 05 Dec 2024 20:31:48 +0000
Message-ID: <362195.patch.6022f67b07b6@nixpkgs.nixlore.dev>
In-Reply-To: <362195@nixpkgs.nixlore.dev>
References: <362195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362195/commits/6022f67b07b670c1dc92fa0358dc1f628d70a7fb
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bant/package.nix                            | 4 ++--
 pkgs/by-name/en/envoy/package.nix                           | 4 ++--
 pkgs/by-name/fc/fcitx5-mozc/package.nix                     | 2 +-
 pkgs/by-name/mo/mozc/package.nix                            | 2 +-
 pkgs/by-name/pe/perf_data_converter/package.nix             | 4 ++--
 pkgs/by-name/pr/protoc-gen-js/package.nix                   | 2 +-
 pkgs/by-name/te/tensorflow-lite/package.nix                 | 6 +++---
 pkgs/by-name/ve/verible/package.nix                         | 2 +-
 pkgs/development/python-modules/jaxlib/default.nix          | 6 +++---
 .../python-modules/tensorflow-probability/default.nix       | 2 +-
 10 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ba/bant/package.nix b/pkgs/by-name/ba/bant/package.nix
index a51ff334722e..c70e6321e72e 100644
--- a/pkgs/by-name/ba/bant/package.nix
+++ b/pkgs/by-name/ba/bant/package.nix
@@ -40,8 +40,8 @@ buildBazelPackage rec {
   fetchAttrs = {
     hash =
       {
-        aarch64-linux = lib.fakeHash;
-        x86_64-linux = lib.fakeHash;
+        aarch64-linux = "sha256-L3zoUCIvWwqVEtvlJWLeSHBx27nJ+vv5IgiNY6FYTuc=";
+        x86_64-linux = "sha256-AZE8WIEFGioD3eCZIzA7L3Gp6KQ/4KjQM/HYCRWAqdQ=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 20f4f9f6972e..6d3e40f9032a 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -37,8 +37,8 @@ let
   # these need to be updated for any changes to fetchAttrs
   depsHash =
     {
-      x86_64-linux = lib.fakeHash;
-      aarch64-linux = lib.fakeHash;
+      x86_64-linux = "sha256-yi9lYmdWcUApRSwwSFR8KhAckQYncvXPSQrISVYapv8=";
+      aarch64-linux = "sha256-qyayZqdtiBWyoqVc6kmMmxi6SSEqvj4RQfKoF6CDDa8=";
     }
     .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 in
diff --git a/pkgs/by-name/fc/fcitx5-mozc/package.nix b/pkgs/by-name/fc/fcitx5-mozc/package.nix
index 0a7a136b4c08..2fc4caff7326 100644
--- a/pkgs/by-name/fc/fcitx5-mozc/package.nix
+++ b/pkgs/by-name/fc/fcitx5-mozc/package.nix
@@ -62,7 +62,7 @@ buildBazelPackage {
       rm -rf $bazelOut/external/fcitx5
     '';
 
-    sha256 = lib.fakeHash;
+    sha256 = "sha256-xF6XEUqEbEyoklJM98RUHKMEtsTpVCOLqgPAHCBQuUk=";
   };
 
   preConfigure = ''
diff --git a/pkgs/by-name/mo/mozc/package.nix b/pkgs/by-name/mo/mozc/package.nix
index c3b9c00921e5..e18fc5abe32f 100644
--- a/pkgs/by-name/mo/mozc/package.nix
+++ b/pkgs/by-name/mo/mozc/package.nix
@@ -45,7 +45,7 @@ buildBazelPackage rec {
   inherit bazel;
 
   fetchAttrs = {
-    sha256 = lib.fakeHash;
+    sha256 = "sha256-le3ZidXmjw1cXlCNYXpz3Oem1O6C5WGf99gp8mk4Oy8=";
 
     # remove references of buildInputs and zip code files
     preInstall = ''
diff --git a/pkgs/by-name/pe/perf_data_converter/package.nix b/pkgs/by-name/pe/perf_data_converter/package.nix
index 5ac14b44a3a7..2c63bf3bb599 100644
--- a/pkgs/by-name/pe/perf_data_converter/package.nix
+++ b/pkgs/by-name/pe/perf_data_converter/package.nix
@@ -38,8 +38,8 @@ buildBazelPackage rec {
   fetchAttrs = {
     hash =
       {
-        aarch64-linux = lib.fakeHash;
-        x86_64-linux = lib.fakeHash;
+        aarch64-linux = "sha256-GK5UB5Om0hGsgyiipyRjDG8LymLtThvUd9Cjt97+ue8=";
+        x86_64-linux = "sha256-udo3EmbbZFmZ0L60htocXdFA3fo8MflsKC9ZXSUJkXc=";
       }
       .${system} or (throw "No hash for system: ${system}");
   };
diff --git a/pkgs/by-name/pr/protoc-gen-js/package.nix b/pkgs/by-name/pr/protoc-gen-js/package.nix
index 6b120fdc78a3..04863b115e7e 100644
--- a/pkgs/by-name/pr/protoc-gen-js/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-js/package.nix
@@ -19,7 +19,7 @@ buildBazelPackage rec {
 
   LIBTOOL = lib.optionalString stdenv.hostPlatform.isDarwin "${cctools}/bin/libtool";
 
-  fetchAttrs.hash = lib.fakeHash;
+  fetchAttrs.hash = "sha256-F1xVqpMNEn8iDNy5zWm1PPa83TT3/4X74Z29sIuIuys=";
 
   buildAttrs.installPhase = ''
     mkdir -p $out/bin
diff --git a/pkgs/by-name/te/tensorflow-lite/package.nix b/pkgs/by-name/te/tensorflow-lite/package.nix
index 605389b642f2..260af8ca1817 100644
--- a/pkgs/by-name/te/tensorflow-lite/package.nix
+++ b/pkgs/by-name/te/tensorflow-lite/package.nix
@@ -10,11 +10,11 @@ let
   pythonEnv = buildPackages.python3.withPackages (ps: with ps; [ distutils numpy ]);
   bazelDepsSha256ByBuildAndHost = {
     x86_64-linux = {
-      x86_64-linux = lib.fakeHash;
-      aarch64-linux = lib.fakeHash;
+      x86_64-linux = "sha256-AQlQH3Cd7VSqMUTO7f1I2MVAbTiKxYJwEQrmyA8fclk=";
+      aarch64-linux = "sha256-69D037FQr2QmLG28QEiGhPdTNIO/4uiZ+KQLFMrdJnY=";
     };
     aarch64-linux = {
-      aarch64-linux = lib.fakeHash;
+      aarch64-linux = "sha256-4rmvxF6X3dTGNdM2P/xWiNUyLnw5kUzsBbQqOnHxTqg=";
     };
   };
   bazelHostConfigName.aarch64-linux = "elinux_aarch64";
diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index 771a77ee2364..10cdee1ee586 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -40,7 +40,7 @@ buildBazelPackage rec {
   ];
 
   fetchAttrs = {
-    hash = lib.fakeHash;
+    hash = "sha256-1971ZjIz/6PTihwsSa3ccog3p06aDU+5YC9twASRWr4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index 2299bb9d80c0..f2446ef9c9e5 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -385,11 +385,11 @@ let
       sha256 =
         (
           if cudaSupport then
-            { x86_64-linux = lib.fakeHash; }
+            { x86_64-linux = "sha256-3ITBU7DplS7xXs1ndbGxzpczik9umuTkmnOo36Bhs3M="; }
           else
             {
-              x86_64-linux = lib.fakeHash;
-              aarch64-linux = lib.fakeHash;
+              x86_64-linux = "sha256-3ITBU7DplS7xXs1ndbGxzpczik9umuTkmnOo36Bhs3M=";
+              aarch64-linux = "sha256-5fJHpXF7vvKOzoPc6rGNU/udPgnYrRoBO73dWQQXNJs=";
             }
         ).${effectiveStdenv.system} or (throw "jaxlib: unsupported system: ${effectiveStdenv.system}");
 
diff --git a/pkgs/development/python-modules/tensorflow-probability/default.nix b/pkgs/development/python-modules/tensorflow-probability/default.nix
index eb773ef22ff3..a3e14cea9e09 100644
--- a/pkgs/development/python-modules/tensorflow-probability/default.nix
+++ b/pkgs/development/python-modules/tensorflow-probability/default.nix
@@ -66,7 +66,7 @@ let
     LIBTOOL = lib.optionalString stdenv.hostPlatform.isDarwin "${cctools}/bin/libtool";
 
     fetchAttrs = {
-      sha256 = lib.fakeHash;
+      sha256 = "sha256-1VVrKARZsWg/UT9K8rcGjl5A91Sif+DgoeAu+oeaFV8=";
     };
 
     buildAttrs = {
