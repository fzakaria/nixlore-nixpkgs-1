From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcbor: fix cmake build on case-insensitive FS (on darwin)
Date: Sun, 06 Apr 2025 21:54:28 +0000
Message-ID: <396662.patch.380c21f03569@nixpkgs.nixlore.dev>
In-Reply-To: <396662@nixpkgs.nixlore.dev>
References: <396662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396662/commits/380c21f03569fcea36ab2864b02d60cce8b7470d
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tarball already contains a `BUILD` file (not directory), which makes
the cmake configure implementation to fail when creating the `build`
directory. This is happening because for some file systems (e.g. on
darwin), file names that differ only in case are considered duplicate.

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/li/libcbor/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/libcbor/package.nix b/pkgs/by-name/li/libcbor/package.nix
index a5e1585e8489..6ac40aa1f480 100644
--- a/pkgs/by-name/li/libcbor/package.nix
+++ b/pkgs/by-name/li/libcbor/package.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmocka # cmake expects cmocka module
   ];
 
+  # BUILD file already exists in the source
+  cmakeBuildDir = "build.dir";
+
   cmakeFlags =
     lib.optional finalAttrs.finalPackage.doCheck "-DWITH_TESTS=ON"
     ++ lib.optional (!stdenv.hostPlatform.isStatic) "-DBUILD_SHARED_LIBS=ON";
