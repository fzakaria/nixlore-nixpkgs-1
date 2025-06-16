From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.android: always build bionic from source
Date: Mon, 16 Jun 2025 00:45:00 +0000
Message-ID: <417104.patch.675345995298@nixpkgs.nixlore.dev>
In-Reply-To: <417104@nixpkgs.nixlore.dev>
References: <417104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417104/commits/675345995298ea0497e4f936ad8a79c2a904ae5f
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fd2450d33d5..9727f5442754 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7822,12 +7822,7 @@ with pkgs;
 
   bc-soci = callPackage ../development/libraries/soci/bc-soci.nix { };
 
-  # TODO(@Ericson2314): Build bionic libc from source
-  bionic =
-    if stdenv.hostPlatform.useAndroidPrebuilt then
-      pkgs."androidndkPkgs_${stdenv.hostPlatform.androidNdkVersion}".libraries
-    else
-      callPackage ../os-specific/linux/bionic-prebuilt { };
+  bionic = callPackage ../os-specific/linux/bionic-prebuilt { };
 
   inherit (callPackage ../development/libraries/boost { inherit (buildPackages) boost-build; })
     boost177
