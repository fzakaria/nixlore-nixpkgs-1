From: "Chan Siu Man" <siuman.chan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Refactor with `writableTmpDirAsHomeHook`
Date: Sat, 22 Mar 2025 20:35:45 +0000
Message-ID: <392193.patch.478e3d6656e0@nixpkgs.nixlore.dev>
In-Reply-To: <392193@nixpkgs.nixlore.dev>
References: <392193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392193/commits/478e3d6656e0d68b9d79b44ab52c7b42238ac58e
X-GitHub-Login: Chan-Siu-Man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace ad-hoc `preBuild` and `postFixup` with `writableTmpDirAsHomeHook`.
---
 .../ibus-engines/ibus-table-chinese/default.nix        | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
index b3fa027bec8a..ce6b3f39da03 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
@@ -8,6 +8,7 @@
   ibus-table,
   python3,
   cmake,
+  writableTmpDirAsHomeHook,
 }:
 
 let
@@ -62,22 +63,15 @@ stdenv.mkDerivation {
   # FileExistsError: [Errno 17] File exists: '/build/tmp.BfVAUM4llr/ibus-table-chinese/.local/share/ibus-table'
   enableParallelBuilding = false;
 
-  preBuild = ''
-    export HOME=$(mktemp -d)/ibus-table-chinese
-  '';
-
   # Fix missing share/ibus-table, see https://github.com/NixOS/nixpkgs/issues/392191
   postInstall = ''
     cp -r /build/source/share/ibus-table $out/share
   '';
 
-  postFixup = ''
-    rm -rf $HOME
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
+    writableTmpDirAsHomeHook
   ];
 
   buildInputs = [
