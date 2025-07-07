From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libtorrent-rasterbar-2_0_x: fix cross compilation
Date: Mon, 07 Jul 2025 13:08:05 +0000
Message-ID: <423198.patch.501471b6ec62@nixpkgs.nixlore.dev>
In-Reply-To: <423198@nixpkgs.nixlore.dev>
References: <423198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423198/commits/501471b6ec62d9a4aafbf84d5052cf2328c6fc2a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
index c1789401d9af..9b959a454fe4 100644
--- a/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
+++ b/pkgs/by-name/li/libtorrent-rasterbar-2_0_x/package.nix
@@ -32,16 +32,20 @@ stdenv.mkDerivation {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
 
   buildInputs = [
     boostPython
     openssl
     zlib
-    python3
     ncurses
   ];
 
+  strictDeps = true;
+
   patches = [
     # provide distutils alternative for python 3.12
     ./distutils.patch
