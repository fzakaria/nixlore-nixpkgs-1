From: "Alexander Borsuk" <me@alex.bio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/54] xcbuild: Fix build errors after cmake 4 upgrade
Date: Sat, 29 Mar 2025 22:09:08 +0000
Message-ID: <394444.patch.fc90fab71c01@nixpkgs.nixlore.dev>
In-Reply-To: <394444@nixpkgs.nixlore.dev>
References: <394444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394444/commits/fc90fab71c01869f750af345633123d1022d7fe5
X-GitHub-Login: biodranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is required for cmake 4+ to fix this build error:
> Compatibility with CMake < 3.5 has been removed from CMake.

As xcbuild repo is archived, there is no any other way to fix it upstream.
---
 pkgs/by-name/xc/xcbuild/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/xc/xcbuild/package.nix b/pkgs/by-name/xc/xcbuild/package.nix
index 04ed9832a6ab..e9daa2ee4b7f 100644
--- a/pkgs/by-name/xc/xcbuild/package.nix
+++ b/pkgs/by-name/xc/xcbuild/package.nix
@@ -123,6 +123,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
+  # CMake 4 dropped support of versions lower than 3.5, and versions
+  # lower than 3.10 are deprecated.
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.10")
+  ];
+
   nativeBuildInputs = [
     cmake
     makeBinaryWrapper
