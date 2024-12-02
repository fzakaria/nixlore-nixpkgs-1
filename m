From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gretl: fix build with clang
Date: Mon, 02 Dec 2024 22:18:46 +0000
Message-ID: <361237.patch.efcca8d543ec@nixpkgs.nixlore.dev>
In-Reply-To: <361237@nixpkgs.nixlore.dev>
References: <361237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361237/commits/efcca8d543ec90bed3554f071b551c28b61f1e4e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/math/gretl/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/math/gretl/default.nix b/pkgs/applications/science/math/gretl/default.nix
index e92709d2820c..430b88008ac2 100644
--- a/pkgs/applications/science/math/gretl/default.nix
+++ b/pkgs/applications/science/math/gretl/default.nix
@@ -15,6 +15,7 @@
   openblas,
   readline,
   pkg-config,
+  llvmPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,12 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
     mpfr
     openblas
     readline
-  ];
+  ] ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
   nativeBuildInputs = [
     pkg-config
   ];
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.cc.isClang "-lomp";
+
   enableParallelBuilding = true;
   # Missing install depends:
   #  cp: cannot stat '...-gretl-2022c/share/gretl/data/plotbars': Not a directory
