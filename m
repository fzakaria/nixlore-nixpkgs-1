From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btop: enable amd gpu support
Date: Fri, 22 Mar 2024 18:51:09 +0000
Message-ID: <298135.patch.4b53a1352933@nixpkgs.nixlore.dev>
In-Reply-To: <298135@nixpkgs.nixlore.dev>
References: <298135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298135/commits/4b53a13529339fe0889431e56a3423860ed29670
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/btop/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
index ba5f01b843bb..bec6c262e9e9 100644
--- a/pkgs/tools/system/btop/default.nix
+++ b/pkgs/tools/system/btop/default.nix
@@ -11,6 +11,7 @@
 , cudaPackages
 , rocmSupport ? config.rocmSupport
 , rocmPackages
+, makeWrapper
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +27,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ] ++ lib.optionals cudaSupport [
     cudaPackages.autoAddDriverRunpath
-  ];
+  ] ++ lib.optional rocmSupport makeWrapper;
 
   buildInputs = lib.optionals stdenv.isDarwin [
     darwin.apple_sdk_11_0.frameworks.CoreFoundation
@@ -37,6 +38,9 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     ${removeReferencesTo}/bin/remove-references-to -t ${stdenv.cc.cc} $(readlink -f $out/bin/btop)
+  '' + lib.optionalString rocmSupport ''
+    wrapProgram $out/bin/btop \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ rocmPackages.rocm-smi ]}"
   '';
 
   postPhases = lib.optionals rocmSupport [ "postPatchelf" ];
