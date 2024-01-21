From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] melonDS: set strictDeps as true
Date: Sun, 21 Jan 2024 15:31:31 +0000
Message-ID: <282620.patch.b36862b5d3e9@nixpkgs.nixlore.dev>
In-Reply-To: <282620@nixpkgs.nixlore.dev>
References: <282620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282620/commits/b36862b5d3e9065becd32c96d64cbf8c7db279cc
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Why does it not find extra-cmake-modules in nativeBuildInputs?

  Let's mark it on issue https://github.com/NixOS/nixpkgs/issues/178468
---
 pkgs/applications/emulators/melonDS/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/emulators/melonDS/default.nix b/pkgs/applications/emulators/melonDS/default.nix
index 8d119548c6db..76efb9b42df7 100644
--- a/pkgs/applications/emulators/melonDS/default.nix
+++ b/pkgs/applications/emulators/melonDS/default.nix
@@ -33,13 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
     pkg-config
     wrapQtAppsHook
   ];
 
   buildInputs = [
     SDL2
+    extra-cmake-modules
     libarchive
     libslirp
     libGL
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
+  strictDeps = true;
+
   qtWrapperArgs = [
     "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libpcap ]}"
   ];
