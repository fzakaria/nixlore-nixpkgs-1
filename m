From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] arpack: add ISO C bindings
Date: Sun, 22 Dec 2024 21:16:49 +0000
Message-ID: <367463.patch.3245e19ca1dc@nixpkgs.nixlore.dev>
In-Reply-To: <367463@nixpkgs.nixlore.dev>
References: <367463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367463/commits/3245e19ca1dca46d3e9604e1680c94765a69ade9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 07cdea2ae5005c6396eafd9d87e1cdec6c0c2a4b)
---
 pkgs/by-name/ar/arpack/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index 06503bbc7ddd..d8da13ac5680 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
     "-DBUILD_SHARED_LIBS=ON"
     "-DINTERFACE64=${if blas.isILP64 then "1" else "0"}"
     "-DMPI=${if useMpi then "ON" else "OFF"}"
+    "-DICB=ON"
   ];
 
   preCheck = ''
