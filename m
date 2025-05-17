From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pybullet: fix build with GCC 14
Date: Sat, 17 May 2025 11:10:16 +0000
Message-ID: <407893.patch.a94224f33b3e@nixpkgs.nixlore.dev>
In-Reply-To: <407893@nixpkgs.nixlore.dev>
References: <407893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407893/commits/a94224f33b3ee47c35b975cd8ba9cb30c6104f50
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 295c2bd76256e88731c06f5e9a5ae38b5c27d442)
---
 pkgs/development/python-modules/pybullet/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pybullet/default.nix b/pkgs/development/python-modules/pybullet/default.nix
index 48922b7990a2..63b8ac132026 100644
--- a/pkgs/development/python-modules/pybullet/default.nix
+++ b/pkgs/development/python-modules/pybullet/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy ];
 
+  # Fix GCC 14 build.
+  # from incompatible pointer type [-Wincompatible-pointer-types
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   patches = [
     # make sure X11 and OpenGL can be found at runtime
     ./static-libs.patch
