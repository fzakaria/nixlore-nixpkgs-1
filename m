From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quirc: do not create no-version .so symlink if it exists already
Date: Sun, 21 Jul 2024 13:55:07 +0000
Message-ID: <328916.patch.f22d55cc2aa9@nixpkgs.nixlore.dev>
In-Reply-To: <328916@nixpkgs.nixlore.dev>
References: <328916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328916/commits/f22d55cc2aa910007cdb83be8efef043413c55a4
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Missed that a bump in #328420 changes this part of installation
---
 pkgs/tools/graphics/quirc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/graphics/quirc/default.nix b/pkgs/tools/graphics/quirc/default.nix
index 938b9c37872f..03e104f18045 100644
--- a/pkgs/tools/graphics/quirc/default.nix
+++ b/pkgs/tools/graphics/quirc/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     dylib=$out/lib/libquirc.${finalAttrs.version}.dylib
     ${stdenv.cc.targetPrefix}install_name_tool -id "$dylib" "$dylib"
   '' else ''
-    ln -s $out/lib/libquirc.so.* $out/lib/libquirc.so
+    test -e "$out/lib/libquirc.so" || ln -s $out/lib/libquirc.so.* $out/lib/libquirc.so
   '');
 
   meta = {
