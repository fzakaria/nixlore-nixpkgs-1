From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "libselinux: fix build with musl (#119472)"
Date: Sat, 14 Sep 2024 07:37:07 +0000
Message-ID: <341764.patch.b8cccde6f726@nixpkgs.nixlore.dev>
In-Reply-To: <341764@nixpkgs.nixlore.dev>
References: <341764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341764/commits/b8cccde6f7260e81ec64dc7ac7a1f34ec7d33563
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit fc141a889d05b05719f6b70f617cc500beea3c38.

Whatever build failure required this hack is no longer occurring, and
not inculding unistd.h had the side effect of turning a lot of
function calls into implicit declarations, which is now a hard error
with GCC 14.
---
 pkgs/os-specific/linux/libselinux/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/os-specific/linux/libselinux/default.nix b/pkgs/os-specific/linux/libselinux/default.nix
index 583f6af2bc67..104b1a7aaf1c 100644
--- a/pkgs/os-specific/linux/libselinux/default.nix
+++ b/pkgs/os-specific/linux/libselinux/default.nix
@@ -80,11 +80,6 @@ stdenv.mkDerivation (rec {
     "PYTHON_SETUP_ARGS=--no-build-isolation"
   ];
 
-  postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
-    substituteInPlace src/procattr.c \
-      --replace "#include <unistd.h>" ""
-  '';
-
   preInstall = lib.optionalString enablePython ''
     mkdir -p $py/${python3.sitePackages}/selinux
   '';
