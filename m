From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] copper: 4.6 -> 9.0
Date: Sun, 20 Apr 2025 00:49:12 +0000
Message-ID: <400210.patch.276eec3759a3@nixpkgs.nixlore.dev>
In-Reply-To: <400210@nixpkgs.nixlore.dev>
References: <400210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400210/commits/276eec3759a3b91581a3d7f5e13b43158652a260
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/copper/package.nix | 42 ++++++++++++++++--------------
 1 file changed, 23 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/co/copper/package.nix b/pkgs/by-name/co/copper/package.nix
index d6b24177d291..dc96ec4d916f 100644
--- a/pkgs/by-name/co/copper/package.nix
+++ b/pkgs/by-name/co/copper/package.nix
@@ -3,32 +3,36 @@
   stdenv,
   fetchurl,
   libffi,
+  getopt,
+  llvmPackages,
 }:
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "copper";
-  version = "4.6";
+  version = "9.0";
+
   src = fetchurl {
-    url = "https://tibleiz.net/download/copper-${version}-src.tar.gz";
-    sha256 = "sha256-tyxAMJp4H50eBz8gjt2O3zj5fq6nOIXKX47wql8aUUg=";
+    url = "https://tibleiz.net/download/copper-${finalAttrs.version}-src.tar.gz";
+    hash = "sha256-P6CuAeO7y69uDvkivaSX/8EHkihgk3/Co7K0Skg4ApI=";
   };
-  buildInputs = [
-    libffi
-  ];
+
   postPatch = ''
     patchShebangs .
   '';
-  buildPhase = ''
-    make BACKEND=elf64 boot-elf64
-    make BACKEND=elf64 COPPER=stage3/copper-elf64 copper-elf64
-  '';
-  installPhase = ''
-    make BACKEND=elf64 install prefix=$out
-  '';
-  meta = with lib; {
+
+  nativeBuildInputs = [
+    getopt
+    llvmPackages.libllvm
+  ];
+
+  buildInputs = [ libffi ];
+
+  makeFlags = [ "prefix=$(out)" ];
+
+  meta = {
     description = "Simple imperative language, statically typed with type inference and genericity";
     homepage = "https://tibleiz.net/copper/";
-    license = licenses.bsd2;
-    platforms = platforms.x86_64;
-    broken = true;
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.x86_64;
   };
-}
+})
