From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] arpack: add ISO C bindings
Date: Tue, 19 Nov 2024 13:03:27 +0000
Message-ID: <357259.patch.07cdea2ae500@nixpkgs.nixlore.dev>
In-Reply-To: <357259@nixpkgs.nixlore.dev>
References: <357259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357259/commits/07cdea2ae5005c6396eafd9d87e1cdec6c0c2a4b
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
