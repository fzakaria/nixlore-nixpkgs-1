From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awesome: enable on darwin
Date: Mon, 02 Jun 2025 00:35:48 +0000
Message-ID: <413085.patch.4c5458588a1d@nixpkgs.nixlore.dev>
In-Reply-To: <413085@nixpkgs.nixlore.dev>
References: <413085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413085/commits/4c5458588a1d0b126e068eb7ad6ad85556db2793
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/applications/window-managers/awesome/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 2e60bcf41e68..75008d4e7af9 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -126,17 +126,22 @@ stdenv.mkDerivation rec {
     "-DOVERRIDE_VERSION=${version}"
   ] ++ lib.optional lua.pkgs.isLuaJIT "-DLUA_LIBRARY=${lua}/lib/libluajit-5.1.so";
 
+  DYLD_LIBRARY_PATH = lib.optional stdenv.hostPlatform.isDarwin (lib.makeLibraryPath [ cairo ]);
+
   GI_TYPELIB_PATH = "${pango.out}/lib/girepository-1.0";
   # LUA_CPATH and LUA_PATH are used only for *building*, see the --search flags
   # below for how awesome finds the libraries it needs at runtime.
   LUA_CPATH = "${luaEnv}/lib/lua/${lua.luaversion}/?.so";
   LUA_PATH = "${luaEnv}/share/lua/${lua.luaversion}/?.lua;;";
 
+  makeWrapperArgs = lib.optionalString stdenv.hostPlatform.isDarwin "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ cairo ]}";
+
   postInstall = ''
     # Don't use wrapProgram or the wrapper will duplicate the --search
     # arguments every restart
     mv "$out/bin/awesome" "$out/bin/.awesome-wrapped"
     makeWrapper "$out/bin/.awesome-wrapped" "$out/bin/awesome" \
+      $makeWrapperArgs \
       --set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE" \
       --add-flags '--search ${luaEnv}/lib/lua/${lua.luaversion}' \
       --add-flags '--search ${luaEnv}/share/lua/${lua.luaversion}' \
@@ -158,6 +163,6 @@ stdenv.mkDerivation rec {
       lovek323
       rasendubi
     ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
