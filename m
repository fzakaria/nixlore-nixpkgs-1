From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] xnec2c: use finalAttrs pattern
Date: Tue, 11 Feb 2025 16:40:39 +0000
Message-ID: <381218.patch.055d481453a8@nixpkgs.nixlore.dev>
In-Reply-To: <381218@nixpkgs.nixlore.dev>
References: <381218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381218/commits/055d481453a81170a796b3e8576c4dbfe690f16e
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xn/xnec2c/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
index aa9ad3322f3e..7e6e13526de7 100644
--- a/pkgs/by-name/xn/xnec2c/package.nix
+++ b/pkgs/by-name/xn/xnec2c/package.nix
@@ -13,12 +13,12 @@
 
 assert (!blas.isILP64) && (!lapack.isILP64);
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xnec2c";
   version = "4.4.16";
 
   src = fetchurl {
-    url = "https://www.xnec2c.org/releases/${pname}-v${version}.tar.gz";
+    url = "https://www.xnec2c.org/releases/${finalAttrs.pname}-v${finalAttrs.version}.tar.gz";
     hash = "sha256-XiZi8pfmfHjGpePkRy/pF1TA+5RdxX4AGuKzG5Wqrmk=";
   };
 
@@ -45,4 +45,4 @@ stdenv.mkDerivation rec {
     # Darwin support likely to be fixed upstream in the next release
     broken = stdenv.hostPlatform.isDarwin;
   };
-}
+})
