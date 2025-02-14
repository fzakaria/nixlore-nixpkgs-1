From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] pcl: mark as broken on darwin
Date: Fri, 14 Feb 2025 12:15:11 +0000
Message-ID: <382027.patch.40f5f68c88c6@nixpkgs.nixlore.dev>
In-Reply-To: <382027@nixpkgs.nixlore.dev>
References: <382027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382027/commits/40f5f68c88c6a9c81dbb04138528a0517bd2eb3f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/nix/store/8z1vw2lkj3d5333lppbgbl9fbkk0n65p-eigen-3.4.0/include/eigen3/Eigen/Core:70:10:
fatal error: 'omp.h' file not found
---
 pkgs/by-name/pc/pcl/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index c8e2372e994b..b96bdbb24a39 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -84,5 +84,9 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = with lib.platforms; linux ++ darwin;
+    badPlatforms = [
+      # fatal error: 'omp.h' file not found
+      lib.systems.inspect.patterns.isDarwin
+    ];
   };
 })
