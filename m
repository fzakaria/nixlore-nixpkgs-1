From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtk: fix libGL include dir
Date: Fri, 27 Dec 2024 17:43:34 +0000
Message-ID: <368595.patch.3ef6e71ead82@nixpkgs.nixlore.dev>
In-Reply-To: <368595@nixpkgs.nixlore.dev>
References: <368595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368595/commits/3ef6e71ead82afa094eeb4680e4c30570eafe111
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vtk/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index e8a7b27a4fe0..60b7ae238b83 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
       "-DVTK_MODULE_ENABLE_VTK_RenderingExternal=YES"
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "-DOPENGL_INCLUDE_DIR=${libGL}/include"
+      "-DOPENGL_INCLUDE_DIR=${lib.getInclude libGL}/include"
       (lib.cmakeBool "VTK_OPENGL_HAS_EGL" enableEgl)
     ]
     ++ [
