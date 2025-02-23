From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llama-cpp-python: enable parallel building
Date: Sun, 23 Feb 2025 20:12:23 +0000
Message-ID: <384598.patch.faf75b65ae18@nixpkgs.nixlore.dev>
In-Reply-To: <384598@nixpkgs.nixlore.dev>
References: <384598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384598/commits/faf75b65ae18408c249be32019f800de5a90c7c3
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index 90e2d9f7d0cb..12ee8778bebb 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -80,9 +80,7 @@ buildPythonPackage rec {
     ]
   );
 
-  preBuild = ''
-    export CMAKE_BUILD_PARALLEL_LEVEL="$NIX_BUILD_CORES"
-  '';
+  enableParallelBuilding = true;
 
   nativeBuildInputs = [
     cmake
