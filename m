From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix(ibusMinimal): ibusMinimal fix cross-compile
Date: Wed, 02 Jul 2025 07:38:39 +0000
Message-ID: <421705.patch.226b308d74ef@nixpkgs.nixlore.dev>
In-Reply-To: <421705@nixpkgs.nixlore.dev>
References: <421705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421705/commits/226b308d74ef37354c8b21e7a31051cbc7b45e25
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this change:

`nix build .#pkgsCross.aarch64-multiplatform.ibusMinimal`

results in

       > zh_TW.po: 600 translated messages.
       > zh_CN.po: 586 translated messages, 3 fuzzy translations, 11 untranslated messages.
       > it.po: 263 translated messages, 3 fuzzy translations, 349 untranslated messages.
       > make[3]: Leaving directory '/build/source/po'
       > touch stamp-po
       > make[2]: Leaving directory '/build/source/po'
       > Making all in engine
       > make[2]: Entering directory '/build/source/engine'
       >   GEN      simple.xml
       >   GEN      .gitignore
       >   VALAC    ibus_engine_simple_vala.stamp
       > error: Package `ibus-1.0' not found in specified Vala API directories or GObject-Introspection GIR directories
       > Compilation failed: 1 error(s), 0 warning(s)
       > make[2]: *** [Makefile:737: ibus_engine_simple_vala.stamp] Error 1
       > make[2]: Leaving directory '/build/source/engine'
       > make[1]: *** [Makefile:713: all-recursive] Error 1
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:620: all] Error 2

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/tools/inputmethods/ibus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
index 6c47a6b6e441..7f9e29b7e915 100644
--- a/pkgs/tools/inputmethods/ibus/default.nix
+++ b/pkgs/tools/inputmethods/ibus/default.nix
@@ -187,6 +187,7 @@ stdenv.mkDerivation (finalAttrs: {
       isocodes
       json-glib
       libX11
+      vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
     ]
     ++ lib.optionals (!libOnly) [
       gtk3
@@ -194,7 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
       gdk-pixbuf
       libdbusmenu-gtk3
       libnotify
-      vala # for share/vala/Makefile.vapigen (PKG_CONFIG_VAPIGEN_VAPIGEN)
     ]
     ++ lib.optionals withWayland [
       libxkbcommon
