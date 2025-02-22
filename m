From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ibus-engines.table-chinese: remove with lib
Date: Sat, 22 Feb 2025 03:50:38 +0000
Message-ID: <384140.patch.2eaf5da7fb8a@nixpkgs.nixlore.dev>
In-Reply-To: <384140@nixpkgs.nixlore.dev>
References: <384140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384140/commits/2eaf5da7fb8a4f493f7d7db5dc73dd4b2c5bb0f1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ibus-engines/ibus-table-chinese/default.nix        | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
index e829835af7e8..46a76d88eebd 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-table-chinese/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation {
     src
     cmakeFedoraSrc
   ];
+
   sourceRoot = src.name;
 
   postUnpack = ''
@@ -73,18 +74,19 @@ stdenv.mkDerivation {
     cmake
     pkg-config
   ];
+
   buildInputs = [
     ibus
     ibus-table
     python3
   ];
 
-  meta = with lib; {
+  meta = {
     isIbusEngine = true;
     description = "Chinese tables for IBus-Table";
     homepage = "https://github.com/definite/ibus-table-chinese";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ pneumaticat ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ pneumaticat ];
   };
 }
