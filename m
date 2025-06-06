From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] otb: enable VNL_CONFIG_LEGACY_METHODS
Date: Fri, 06 Jun 2025 05:27:17 +0000
Message-ID: <414430.patch.40335a1cdc90@nixpkgs.nixlore.dev>
In-Reply-To: <414430@nixpkgs.nixlore.dev>
References: <414430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414430/commits/40335a1cdc903e210cc29c5518d84e94927f4102
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otb/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ot/otb/package.nix b/pkgs/by-name/ot/otb/package.nix
index b30b092ae6c6..bac8b0fb193a 100644
--- a/pkgs/by-name/ot/otb/package.nix
+++ b/pkgs/by-name/ot/otb/package.nix
@@ -122,6 +122,7 @@ let
       # enable itk modules for otb
       # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads
       # https://gitlab.orfeo-toolbox.org/orfeotoolbox/otb/-/blob/develop/SuperBuild/CMake/External_itk.cmake?ref_type=heads#L143
+      (lib.cmakeBool "VNL_CONFIG_LEGACY_METHODS" true)
       (lib.cmakeBool "BUILD_TESTING" false)
       (lib.cmakeBool "ITK_BUILD_DEFAULT_MODULES" false)
       (lib.cmakeBool "ITKGroup_Core" false)
