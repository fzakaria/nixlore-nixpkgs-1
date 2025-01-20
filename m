From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnvidia-container: fix dangling symlinks
Date: Mon, 20 Jan 2025 09:32:18 +0000
Message-ID: <375291.patch.835109e06fad@nixpkgs.nixlore.dev>
In-Reply-To: <375291@nixpkgs.nixlore.dev>
References: <375291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375291/commits/835109e06fada6fb0f9d25879ccb0579cd22c92c
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/372148/commits/a5fef0d0f4bc225fa6742506fe0758dd0ef49e78
caused some dangling symlinks in the package output by stubbing
`ldconfig`. This fixes it by recreating the symlinks after the package
is built, keeping the compilation working on `aarch64-linux`.

Can be tested via checking the `result/lib` directory before the
mentioned commit, after it, and with this fix.

Signed-off-by: Moritz Sanft <58110325+msanft@users.noreply.github.com>
---
 pkgs/by-name/li/libnvidia-container/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/li/libnvidia-container/package.nix b/pkgs/by-name/li/libnvidia-container/package.nix
index c4fe9a0da3ae..954e3f796d00 100644
--- a/pkgs/by-name/li/libnvidia-container/package.nix
+++ b/pkgs/by-name/li/libnvidia-container/package.nix
@@ -101,6 +101,15 @@ stdenv.mkDerivation rec {
       --replace-fail ldconfig true
   '';
 
+  # Recreate library symlinks which ldconfig would have created
+  postFixup = ''
+    for lib in libnvidia-container libnvidia-container-go; do
+      rm -f "$out/lib/$lib.so"
+      ln -s "$out/lib/$lib.so.${version}" "$out/lib/$lib.so.1"
+      ln -s "$out/lib/$lib.so.1" "$out/lib/$lib.so"
+    done
+  '';
+
   enableParallelBuilding = true;
 
   preBuild = ''
