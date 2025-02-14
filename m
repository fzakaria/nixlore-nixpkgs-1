From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] flashrom: use finalAttrs
Date: Fri, 14 Feb 2025 21:33:46 +0000
Message-ID: <382143.patch.2d4e8c8083c2@nixpkgs.nixlore.dev>
In-Reply-To: <382143@nixpkgs.nixlore.dev>
References: <382143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382143/commits/2d4e8c8083c293b63d18d80841d5e973997988c7
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashrom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flashrom/package.nix b/pkgs/by-name/fl/flashrom/package.nix
index 100cd76fc6b9..77ea39d34128 100644
--- a/pkgs/by-name/fl/flashrom/package.nix
+++ b/pkgs/by-name/fl/flashrom/package.nix
@@ -16,12 +16,12 @@
   jlinkSupport ? false,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "flashrom";
   version = "1.5.1";
 
   src = fetchurl {
-    url = "https://download.flashrom.org/releases/flashrom-v${version}.tar.xz";
+    url = "https://download.flashrom.org/releases/flashrom-v${finalAttrs.version}.tar.xz";
     hash = "sha256-H5NLB27UnqziA2Vewkn8eGGmuOh/5K73MuR7bkhbYpM=";
   };
 
@@ -80,4 +80,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
     mainProgram = "flashrom";
   };
-}
+})
