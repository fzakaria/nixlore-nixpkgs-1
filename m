From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] fixup! rocmPackages: enable comgr support for compressed device binaries
Date: Mon, 22 Apr 2024 06:14:08 +0000
Message-ID: <305920.patch.63cb031090e9@nixpkgs.nixlore.dev>
In-Reply-To: <305920@nixpkgs.nixlore.dev>
References: <305920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305920/commits/63cb031090e9b6f8f8d8f477b3f5f3d96da0334f
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/rocm-comgr/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
index 75b39a2572b5..76c53c37f415 100644
--- a/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-comgr/default.nix
@@ -38,6 +38,12 @@ in stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
+    (fetchpatch {
+      name = "extend-comgr-isa-compatibility.patch";
+      url = "https://github.com/GZGavinZhao/ROCm-CompilerSupport/commit/ae653fb884fb1e3b4d9fd79fb727b3b027ca69ac.patch";
+      hash = "sha256-V0MOo8n7SSVbtYhUw/AQl9Lbmvb0pHHDSmLKrwE7osM=";
+      stripLen = 2;
+    })
     (fetchpatch {
       name = "comgr-support-compressed-device-binaries.patch";
       url = "https://github.com/GZGavinZhao/ROCm-CompilerSupport/commit/3f86eb4e1818b28f05a3b927b34cf7b4f5e02f9c.patch";
