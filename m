From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bino3d: remove LTO workaround
Date: Sun, 28 Jul 2024 14:09:45 +0000
Message-ID: <330657.patch.a4eb4b0a62df@nixpkgs.nixlore.dev>
In-Reply-To: <330657@nixpkgs.nixlore.dev>
References: <330657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330657/commits/a4eb4b0a62df92e4845c6256d61023966c0802a0
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unnecessary now that #19098 is fixed.
---
 pkgs/applications/video/bino3d/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/applications/video/bino3d/default.nix b/pkgs/applications/video/bino3d/default.nix
index 180fa2fcf0d5..e0ebccac96b8 100644
--- a/pkgs/applications/video/bino3d/default.nix
+++ b/pkgs/applications/video/bino3d/default.nix
@@ -37,12 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     # The optional QVR dependency is not currently packaged.
   ];
 
-  # LTO is currently broken on macOS.
-  # https://github.com/NixOS/nixpkgs/issues/19098
-  cmakeFlags = lib.optionals stdenv.isDarwin [
-    (lib.cmakeBool "CMAKE_INTERPROCEDURAL_OPTIMIZATION_RELEASE" false)
-  ];
-
   meta = {
     description = "Video player with a focus on 3D and Virtual Reality";
     homepage = "https://bino3d.org/";
