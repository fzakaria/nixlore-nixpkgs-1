From: "Saksham Mittal" <git@gotlou.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llama-cpp: add shaderc dependency for Vulkan backend
Date: Sat, 27 Jul 2024 13:16:44 +0000
Message-ID: <330412.patch.a3748d8201a4@nixpkgs.nixlore.dev>
In-Reply-To: <330412@nixpkgs.nixlore.dev>
References: <330412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330412/commits/a3748d8201a4f52e1ea81b3533ebfc0448d548ca
X-GitHub-Login: gotlougit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llama-cpp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 210df98acce3..69ee327cae06 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -23,6 +23,7 @@
 , metalSupport ? stdenv.isDarwin && stdenv.isAarch64 && !openclSupport
 , vulkanSupport ? false
 , rpcSupport ? false
+, shaderc
 , vulkan-headers
 , vulkan-loader
 , ninja
@@ -61,6 +62,7 @@ let
   ];
 
   vulkanBuildInputs = [
+    shaderc
     vulkan-headers
     vulkan-loader
   ];
