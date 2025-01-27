From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.llama-cpp-python: respect NIX_BUILD_CORES
Date: Mon, 27 Jan 2025 01:41:08 +0000
Message-ID: <377188.patch.a8b2a4dbbdc4@nixpkgs.nixlore.dev>
In-Reply-To: <377188@nixpkgs.nixlore.dev>
References: <377188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377188/commits/a8b2a4dbbdc4d27dbabedcefb147fb51f02810cb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cpp-python/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index f7137c0778ee..8f9b293a7ba9 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -56,6 +56,10 @@ buildPythonPackage rec {
     ]
   );
 
+  preBuild = ''
+    export CMAKE_BUILD_PARALLEL_LEVEL="$NIX_BUILD_CORES"
+  '';
+
   nativeBuildInputs = [
     cmake
     ninja
