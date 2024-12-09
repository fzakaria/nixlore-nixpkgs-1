From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openvino: build with tbb_2021_11
Date: Mon, 09 Dec 2024 16:30:55 +0000
Message-ID: <363632.patch.15634ac8bf6a@nixpkgs.nixlore.dev>
In-Reply-To: <363632@nixpkgs.nixlore.dev>
References: <363632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363632/commits/15634ac8bf6a9172c66cd8d8b7521ab3322f9860
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change-Id: I74df9c50c326f2e0746b933376b821d41aebaeee
---
 pkgs/by-name/op/openvino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index 7641287ebfff..0e086de2aab0 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -27,7 +27,7 @@
 , protobuf
 , pugixml
 , snappy
-, tbb_2021_5
+, tbb_2021_11
 , cudaPackages
 }:
 
@@ -153,7 +153,7 @@ stdenv.mkDerivation rec {
     opencv.cxxdev
     pugixml
     snappy
-    tbb_2021_5
+    (tbb_2021_11.override { inherit stdenv; })
   ] ++ lib.optionals cudaSupport [
     cudaPackages.cuda_cudart
   ];
