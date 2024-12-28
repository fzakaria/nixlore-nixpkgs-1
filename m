From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] uasm: 2.56.2 -> 2.57
Date: Sat, 28 Dec 2024 17:04:42 +0000
Message-ID: <368864.patch.64543f6931c7@nixpkgs.nixlore.dev>
In-Reply-To: <368864@nixpkgs.nixlore.dev>
References: <368864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368864/commits/64543f6931c72d967bff3de3596d76992fc35e3f
X-GitHub-Login: IliyanKostov9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ua/uasm/package.nix | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ua/uasm/package.nix b/pkgs/by-name/ua/uasm/package.nix
index 2477abf981cc..70fff1e01afb 100644
--- a/pkgs/by-name/ua/uasm/package.nix
+++ b/pkgs/by-name/ua/uasm/package.nix
@@ -2,36 +2,28 @@
   lib,
   gcc13Stdenv,
   fetchFromGitHub,
-  fetchpatch,
   testers,
   uasm,
 }:
 
 gcc13Stdenv.mkDerivation rec {
   pname = "uasm";
-  version = "2.56.2";
+  version = "2.57";
 
   src = fetchFromGitHub {
     owner = "Terraspace";
-    repo = pname;
-    # Specifying only the tag results in the following error during download:
-    # the given path has multiple possibilities: #<Git::Ref:0x00007f618689c378>, #<Git::Ref:0x00007f618689c1e8>
-    # Probably because upstream has both a tag and a branch with the same name
-    rev = "refs/tags/v${version}";
-    hash = "sha256-QiRBscY6zefeLDDVhS/+j9yIJ+5QhgkDQh1CLl/CslM=";
+    repo = "uasm";
+    tag = "v${version}r";
+    hash = "sha256-HaiK2ogE71zwgfhWL7fesMrNZYnh8TV/kE3ZIS0l85w=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "fix-v2_55-compilation-on-macos.patch";
-      url = "https://github.com/Terraspace/UASM/commit/b50c430cc3083c7f32e288a9f64fe1cafb03091d.patch";
-      sha256 = "sha256-FGFB282LSEKtGD1cIRH+Qi5bye5Gx4xb0Ty4J03xjCU";
-    })
-  ];
-
   enableParallelBuilding = true;
 
-  makefile = if gcc13Stdenv.hostPlatform.isDarwin then "ClangOSX64.mak" else "gccLinux64.mak";
+  makefile =
+    if gcc13Stdenv.hostPlatform.isDarwin then
+      "Makefile-OSX-Clang-64.mak"
+    else
+      "Makefile-Linux-GCC-64.mak";
 
   makeFlags = [ "CC=${gcc13Stdenv.cc.targetPrefix}cc" ];
 
