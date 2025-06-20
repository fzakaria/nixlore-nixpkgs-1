From: "LiteLotus" <lite5h4dow+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] basalt-monado: fix build with cuda (#415264)
Date: Fri, 20 Jun 2025 20:50:39 +0000
Message-ID: <418539.patch.35e8ef431517@nixpkgs.nixlore.dev>
In-Reply-To: <418539@nixpkgs.nixlore.dev>
References: <418539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418539/commits/35e8ef431517db9aa8120110c4cf9b9670f1baaa
X-GitHub-Login: leeaustinadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8119ec3283fb294fea48d03511ef3a3abaabf831)
---
 pkgs/by-name/ba/basalt-monado/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
index cc031c9aa7b5..e37b4f1289a0 100644
--- a/pkgs/by-name/ba/basalt-monado/package.nix
+++ b/pkgs/by-name/ba/basalt-monado/package.nix
@@ -1,4 +1,5 @@
 {
+  config,
   autoPatchelfHook,
   boost,
   bzip2,
@@ -21,6 +22,8 @@
   stdenv,
   tbb,
   xorg,
+  cudaPackages,
+  enableCuda ? config.cudaSupport,
 }:
 stdenv.mkDerivation {
   pname = "basalt-monado";
@@ -63,6 +66,7 @@ stdenv.mkDerivation {
     (lib.cmakeBool "BASALT_INSTANTIATIONS_DOUBLE" false)
     (lib.cmakeBool "BUILD_TESTS" false)
     (lib.cmakeFeature "EIGEN_ROOT" "${eigen}/include/eigen3")
+    (lib.optionals enableCuda "-DCUDA_TOOLKIT_ROOT_DIR=${cudaPackages.cudatoolkit}")
   ];
 
   passthru.updateScript = nix-update-script { };
