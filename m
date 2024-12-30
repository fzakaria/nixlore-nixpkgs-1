From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liblas: fix build with boost 1.86
Date: Mon, 30 Dec 2024 09:42:13 +0000
Message-ID: <369334.patch.aaffc2cce575@nixpkgs.nixlore.dev>
In-Reply-To: <369334@nixpkgs.nixlore.dev>
References: <369334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369334/commits/aaffc2cce575f9177394bd12631f2420544daa9c
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable setting of C++98 standard which was dropped in boost 1.84.0.

Co-authored-by: Reno Dakota <paparodeo@proton.me
---
 pkgs/by-name/li/libLAS/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libLAS/package.nix b/pkgs/by-name/li/libLAS/package.nix
index 5bec9b5f2075..79c067673f5f 100644
--- a/pkgs/by-name/li/libLAS/package.nix
+++ b/pkgs/by-name/li/libLAS/package.nix
@@ -45,6 +45,12 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  # Disable setting of C++98 standard which was dropped in boost 1.84.0
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_CXX_FLAGS "''${CMAKE_CXX_FLAGS} -std=c++98 -ansi")' '#'
+  '';
+
   nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   buildInputs = [
     boost
