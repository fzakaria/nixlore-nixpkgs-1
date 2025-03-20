From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] zvbi: propagate libiconv and libintl
Date: Thu, 20 Mar 2025 00:07:58 +0000
Message-ID: <391408.patch.f5c7f771b24f@nixpkgs.nixlore.dev>
In-Reply-To: <391408@nixpkgs.nixlore.dev>
References: <391408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391408/commits/f5c7f771b24fcb2d9d6e53b35c9d8a63f5d08ca6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zvbi’s `.pc` tries to link libiconv and libintl. Make sure these
libraries are propagated to prevent false negatives detecting it.

(cherry picked from commit a7049cc45c8cf186d888d9e0194e32e3a9993b24)
---
 pkgs/by-name/zv/zvbi/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zv/zvbi/package.nix b/pkgs/by-name/zv/zvbi/package.nix
index b227fb5844bf..97c4c54c7dab 100644
--- a/pkgs/by-name/zv/zvbi/package.nix
+++ b/pkgs/by-name/zv/zvbi/package.nix
@@ -4,6 +4,7 @@
   gitUpdater,
   lib,
   libiconv,
+  libintl,
   stdenv,
   testers,
   validatePkgConfig,
@@ -25,7 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
     validatePkgConfig
   ];
 
-  buildInputs = lib.optional stdenv.isDarwin libiconv;
+  propagatedBuildInputs = [
+    libiconv
+    libintl
+  ];
 
   outputs = [
     "out"
