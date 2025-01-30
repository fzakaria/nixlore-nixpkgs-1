From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srsran: add enableLteRates input option
Date: Thu, 30 Jan 2025 19:31:55 +0000
Message-ID: <378101.patch.7399d4a89971@nixpkgs.nixlore.dev>
In-Reply-To: <378101@nixpkgs.nixlore.dev>
References: <378101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378101/commits/7399d4a89971b553cc025286d96147524fb95b9c
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sr/srsran/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sr/srsran/package.nix b/pkgs/by-name/sr/srsran/package.nix
index 3b32a70f7a6a..98d930b6c24d 100644
--- a/pkgs/by-name/sr/srsran/package.nix
+++ b/pkgs/by-name/sr/srsran/package.nix
@@ -14,6 +14,7 @@
   soapysdr-with-plugins,
   libbladeRF,
   zeromq,
+  enableLteRates ? false,
   enableAvx ? stdenv.hostPlatform.avxSupport,
   enableAvx2 ? stdenv.hostPlatform.avx2Support,
   enableFma ? stdenv.hostPlatform.fmaSupport,
@@ -56,6 +57,7 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DENABLE_WERROR=OFF"
+    (lib.cmakeBool "ENABLE_LTE_RATES" enableLteRates)
     (lib.cmakeBool "ENABLE_AVX" enableAvx)
     (lib.cmakeBool "ENABLE_AVX2" enableAvx2)
     (lib.cmakeBool "ENABLE_FMA" enableFma)
