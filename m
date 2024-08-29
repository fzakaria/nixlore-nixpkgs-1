From: "Alexander Flurie" <alex@flurie.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] set meta.sourceProvenance for bazel bootstrap
Date: Thu, 29 Aug 2024 20:49:33 +0000
Message-ID: <338264.patch.8e8d4a6c365d@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264/commits/8e8d4a6c365d752d4b1601817cc5a7e97bb96b26
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/build-managers/bazel/bazel_7/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 40be93c5b6b7..28b247bf00e6 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -107,6 +107,7 @@ let
   # Bootstrap an existing Bazel so we can vendor deps with vendor mode
   bazel_bootstrap = stdenv.mkDerivation rec {
     name = "bazel_bootstrap";
+
     src = if stdenv.hostPlatform.system == "x86_64-linux" then fetchurl {
       url = "https://github.com/bazelbuild/bazel/releases/download/${version}/bazel_nojdk-${version}-linux-x86_64";
       hash = "sha256-05fHtz47OilpOVYawB17VRVEDpycfYTIHBmwYCOyPjI=";
@@ -144,6 +145,8 @@ let
       wrapProgram $out/bin/bazel \
         --prefix PATH : ${lib.makeBinPath nativeBuildInputs}
     '';
+
+    meta.sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 
   # The bootstrapped Bazel did not work on its own for vendoring, but a wrapped FHS did
