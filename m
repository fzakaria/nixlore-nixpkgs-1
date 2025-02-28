From: "Indy Ray" <arelius@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Blender: Disable assert abort as is expected in blender release builds.
Date: Fri, 28 Feb 2025 22:02:22 +0000
Message-ID: <385913.patch.2a4268bcecec@nixpkgs.nixlore.dev>
In-Reply-To: <385913@nixpkgs.nixlore.dev>
References: <385913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385913/commits/2a4268bcecece2b1f333477dc84a74f4df1a6eb0
X-GitHub-Login: ScatteredRay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Fixes issue on Wayland which hits an assert from terminating Blender, among other potential issues.
* Based on the release config in blender/build_files/cmake/config/blender_release.cmake, which is the expected config for release builds of blender, assert aborts are expected to be disabled. This should also just be a better experience for users.
---
 pkgs/applications/misc/blender/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
index 2df2e3a08805..c5a4aa8405b2 100644
--- a/pkgs/applications/misc/blender/default.nix
+++ b/pkgs/applications/misc/blender/default.nix
@@ -181,6 +181,7 @@ stdenv'.mkDerivation (finalAttrs: {
       "-DPYTHON_NUMPY_PATH=${python3Packages.numpy_1}/${python3.sitePackages}"
       "-DPYTHON_VERSION=${python3.pythonVersion}"
       "-DWITH_ALEMBIC=ON"
+      "-DWITH_ASSERT_ABORT=OFF"
       "-DWITH_BUILDINFO=OFF"
       "-DWITH_CODEC_FFMPEG=ON"
       "-DWITH_CODEC_SNDFILE=ON"
