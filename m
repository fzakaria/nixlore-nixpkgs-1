From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] faiss: 1.9.0 -> 1.10.0
Date: Fri, 31 Jan 2025 08:10:59 +0000
Message-ID: <378223.patch.776672324c87@nixpkgs.nixlore.dev>
In-Reply-To: <378223@nixpkgs.nixlore.dev>
References: <378223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378223/commits/776672324c87c5d3c416df9fcc262094c2598f88
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/facebookresearch/faiss/compare/v1.9.0...v1.10.0

Changelog:
https://github.com/facebookresearch/faiss/releases/tag/v1.10.0
---
 pkgs/by-name/fa/faiss/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 7747113259fb..84ef5f6a1e25 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -25,7 +25,7 @@
 
 let
   pname = "faiss";
-  version = "1.9.0";
+  version = "1.10.0";
 
   inherit (cudaPackages) flags backendStdenv;
 
@@ -50,16 +50,9 @@ stdenv.mkDerivation {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${version}";
-    hash = "sha256-P8TynU6jz5NbcWLdI7n4LX5Gdz0Ks72bmOzQ3LGjQCQ=";
+    hash = "sha256-Jws6AW0rj6N/MOoaxK6N7KaPkjCYN47Il0xzyKZ7Wc0=";
   };
 
-  postPatch = lib.optionalString pythonSupport ''
-    substituteInPlace faiss/python/loader.py \
-      --replace-fail \
-      "# platform-dependent legacy fallback using numpy.distutils.cpuinfo" \
-      "return False"
-  '';
-
   nativeBuildInputs =
     [ cmake ]
     ++ lib.optionals cudaSupport [
