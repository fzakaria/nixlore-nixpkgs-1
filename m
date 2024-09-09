From: "Hissssst" <37012324+hissssst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Adds interpreter to crystal
Date: Mon, 09 Sep 2024 12:11:42 +0000
Message-ID: <340760.patch.71914bd34cb7@nixpkgs.nixlore.dev>
In-Reply-To: <340760@nixpkgs.nixlore.dev>
References: <340760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340760/commits/71914bd34cb7bdd2b41146d0c7741bcbec910427
X-GitHub-Login: hissssst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index c95298cbfe2a..64759e936e4c 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -43,7 +43,7 @@ let
 
   arch = archs.${stdenv.system} or (throw "system ${stdenv.system} not supported");
 
-  nativeCheckInputs = [ git gmp openssl readline libxml2 libyaml libffi ];
+  nativeCheckInputs = [ git gmp openssl readline libxml2 libyaml libffi pcre2 ];
 
   binaryUrl = version: rel:
     if arch == archs.aarch64-linux then
@@ -174,12 +174,15 @@ let
         zlib
         libxml2
         openssl
+        pcre2
+        libffi
       ] ++ extraBuildInputs
       ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
       makeFlags = [
         "CRYSTAL_CONFIG_VERSION=${version}"
         "progress=1"
+        "interpreter=1"
       ];
 
       LLVM_CONFIG = "${llvmPackages.llvm.dev}/bin/llvm-config";
@@ -239,6 +242,7 @@ let
 
       preCheck = ''
         export LIBRARY_PATH=${lib.makeLibraryPath nativeCheckInputs}:$LIBRARY_PATH
+        export LD_LIBRARY_PATH=${lib.makeLibraryPath nativeCheckInputs}:$LD_LIBRARY_PATH
         export PATH=${lib.makeBinPath nativeCheckInputs}:$PATH
       '';
 
