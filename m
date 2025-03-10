From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] milu: unbreak on GCC 14
Date: Mon, 10 Mar 2025 23:25:05 +0000
Message-ID: <388845.patch.293bd74d36ea@nixpkgs.nixlore.dev>
In-Reply-To: <388845@nixpkgs.nixlore.dev>
References: <388845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388845/commits/293bd74d36ea88346e0d83c3411265e5bf8ea1a5
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/milu/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/mi/milu/package.nix b/pkgs/by-name/mi/milu/package.nix
index bed794be48bc..0bbf71a24223 100644
--- a/pkgs/by-name/mi/milu/package.nix
+++ b/pkgs/by-name/mi/milu/package.nix
@@ -39,6 +39,12 @@ stdenv.mkDerivation {
     llvmPackages.libclang
   ];
 
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-incompatible-pointer-types"
+    "-Wno-implicit-function-declaration"
+    "-Wno-error=int-conversion"
+  ];
+
   meta = {
     description = "Higher Order Mutation Testing Tool for C and C++ programs";
     homepage = "https://github.com/yuejia/Milu";
