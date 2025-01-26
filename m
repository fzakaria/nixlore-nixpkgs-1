From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] which: 2.21 -> 2.23
Date: Sun, 26 Jan 2025 07:27:42 +0000
Message-ID: <376906.patch.4a06ebaf70e8@nixpkgs.nixlore.dev>
In-Reply-To: <376906@nixpkgs.nixlore.dev>
References: <376906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376906/commits/4a06ebaf70e87ff780c1d35dd91b90a4dbaa677f
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropped LARGEFILE support override as it was upstreamed as:
    https://git.savannah.gnu.org/cgit/which.git/commit/?id=ff99c8a2aa84237e4546078a2b62a7b2798cd53b

Changes:
- https://git.savannah.gnu.org/cgit/which.git/tree/NEWS?id=a5f8db60de0f5af76b8ef358ce1a5e55b8556e4e
- https://git.savannah.gnu.org/cgit/which.git/diff/NEWS?id=3e2c8f8acc3a333b66b06de234bc9324c6fe5500
---
 pkgs/by-name/wh/which/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/wh/which/package.nix b/pkgs/by-name/wh/which/package.nix
index ae9deecdec54..a739a54f474d 100644
--- a/pkgs/by-name/wh/which/package.nix
+++ b/pkgs/by-name/wh/which/package.nix
@@ -6,23 +6,16 @@
 
 stdenv.mkDerivation rec {
   pname = "which";
-  version = "2.21";
+  version = "2.23";
 
   src = fetchurl {
     url = "mirror://gnu/which/which-${version}.tar.gz";
-    hash = "sha256-9KJFuUEks3fYtJZGv0IfkVXTaqdhS26/g3BdP/x26q0=";
+    hash = "sha256-osVYIm/E2eTOMxvS/Tw/F/lVEV0sAORHYYpO+ZeKKnM=";
   };
 
   strictDeps = true;
   enableParallelBuilding = true;
 
-  env.NIX_CFLAGS_COMPILE = toString (
-    # Enable 64-bit file API. Otherwise `which` fails to find tools
-    # on filesystems with 64-bit inodes (like `btrfs`) when running
-    # binaries from 32-bit systems (like `i686-linux`).
-    lib.optional stdenv.hostPlatform.is32bit "-D_FILE_OFFSET_BITS=64"
-  );
-
   meta = {
     homepage = "https://www.gnu.org/software/which/";
     description = "Shows the full path of (shell) commands";
