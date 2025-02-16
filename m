From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lua-modules/overrides: format
Date: Sun, 16 Feb 2025 00:08:40 +0000
Message-ID: <382446.patch.1b91c4ae1ae9@nixpkgs.nixlore.dev>
In-Reply-To: <382446@nixpkgs.nixlore.dev>
References: <382446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382446/commits/1b91c4ae1ae9e0e36dceb458348323d21bd4235c
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lua-modules/overrides.nix | 525 +++++++++++++--------
 1 file changed, 330 insertions(+), 195 deletions(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 883f25b6998f..955333f948c4 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -1,72 +1,79 @@
 # do not add pkgs, it messes up splicing
-{ stdenv
-, cargo
-, cmake
-
-# plenary utilities
-, which
-, findutils
-, clang
-, coreutils
-, curl
-, cyrus_sasl
-, dbus
-, expat
-, fetchFromGitHub
-, fetchpatch
-, fetchurl
-, fixDarwinDylibNames
-, glib
-, glibc
-, gmp
-, gnulib
-, gnum4
-, gobject-introspection
-, imagemagick
-, installShellFiles
-, lib
-, libevent
-, libiconv
-, libmpack
-, libmysqlclient
-, libpsl
-, libpq
-, libuuid
-, libuv
-, libxcrypt
-, libyaml
-, luajitPackages
-, lua-language-server
-, mariadb
-, magic-enum
-, mpfr
-, neovim-unwrapped
-, openldap
-, openssl
-, pcre
-, pkg-config
-, readline
-, rustPlatform
-, sol2
-, sqlite
-, tomlplusplus
-, tree-sitter
-, unbound
-, vimPlugins
-, vimUtils
-, yajl
-, zip
-, unzip
-, zlib
-, zziplib
+{
+  stdenv,
+  cargo,
+  cmake,
+
+  # plenary utilities
+  which,
+  findutils,
+  clang,
+  coreutils,
+  curl,
+  cyrus_sasl,
+  dbus,
+  expat,
+  fetchFromGitHub,
+  fetchpatch,
+  fetchurl,
+  fixDarwinDylibNames,
+  glib,
+  glibc,
+  gmp,
+  gnulib,
+  gnum4,
+  gobject-introspection,
+  imagemagick,
+  installShellFiles,
+  lib,
+  libevent,
+  libiconv,
+  libmpack,
+  libmysqlclient,
+  libpsl,
+  libpq,
+  libuuid,
+  libuv,
+  libxcrypt,
+  libyaml,
+  luajitPackages,
+  lua-language-server,
+  mariadb,
+  magic-enum,
+  mpfr,
+  neovim-unwrapped,
+  openldap,
+  openssl,
+  pcre,
+  pkg-config,
+  readline,
+  rustPlatform,
+  sol2,
+  sqlite,
+  tomlplusplus,
+  tree-sitter,
+  unbound,
+  vimPlugins,
+  vimUtils,
+  yajl,
+  zip,
+  unzip,
+  zlib,
+  zziplib,
 }:
 
 final: prev:
 let
-  inherit (prev) luaOlder luaAtLeast lua isLuaJIT isLua51;
+  inherit (prev)
+    luaOlder
+    luaAtLeast
+    lua
+    isLuaJIT
+    isLua51
+    ;
 in
 {
-  argparse = prev.argparse.overrideAttrs(oa: {
+  argparse = prev.argparse.overrideAttrs (oa: {
 
     doCheck = true;
     checkInputs = [ final.busted ];
@@ -108,13 +115,14 @@ in
 
   cqueues = prev.cqueues.overrideAttrs (oa: rec {
     # Parse out a version number without the Lua version inserted
-    version = let
-      version' = prev.cqueues.version;
-      rel = lib.splitVersion version';
-      date = lib.head rel;
-      rev = lib.last (lib.splitString "-" (lib.last rel));
-    in
-    "${date}-${rev}";
+    version =
+      let
+        version' = prev.cqueues.version;
+        rel = lib.splitVersion version';
+        date = lib.head rel;
+        rev = lib.last (lib.splitString "-" (lib.last rel));
+      in
+      "${date}-${rev}";
 
     meta.broken = luaOlder "5.1" || luaAtLeast "5.4";
 
@@ -123,13 +131,22 @@ in
     ];
 
     externalDeps = [
-      { name = "CRYPTO"; dep = openssl; }
-      { name = "OPENSSL"; dep = openssl; }
+      {
+        name = "CRYPTO";
+        dep = openssl;
+      }
+      {
+        name = "OPENSSL";
+        dep = openssl;
+      }
     ];
 
     # Upstream rockspec is pointlessly broken into separate rockspecs, per Lua
     # version, which doesn't work well for us, so modify it
-    postConfigure = let inherit (prev.cqueues) pname; in
+    postConfigure =
+      let
+        inherit (prev.cqueues) pname;
+      in
       ''
         # 'all' target auto-detects correct Lua version, which is fine for us as
         # we only have the right one available :)
@@ -145,7 +162,7 @@ in
 
   # Until https://github.com/swarn/fzy-lua/pull/8 is merged,
   # we have to invoke busted manually
-  fzy = prev.fzy.overrideAttrs(oa: {
+  fzy = prev.fzy.overrideAttrs (oa: {
     doCheck = true;
     nativeCheckInputs = [ final.busted ];
     checkPhase = ''
@@ -161,7 +178,8 @@ in
         sha256 = "1vmx039n3nqfx50faqhs3wgiw28ws416rhw6vh6srmh9i826dac7";
       })
     ];
-    /* TODO: separate docs derivation? (pandoc is heavy)
+    /*
+      TODO: separate docs derivation? (pandoc is heavy)
       nativeBuildInputs = [ pandoc ];
       makeFlags = [ "-C doc" "lua-http.html" "lua-http.3" ];
     */
@@ -242,42 +260,55 @@ in
     propagatedBuildInputs = oa.propagatedBuildInputs ++ [ lua-language-server ];
   });
 
-  lmathx = prev.luaLib.overrideLuarocks prev.lmathx (drv:
-    if luaAtLeast "5.1" && luaOlder "5.2" then {
-      version = "20120430.51-1";
-      knownRockspec = (fetchurl {
-        url = "mirror://luarocks/lmathx-20120430.51-1.rockspec";
-        sha256 = "148vbv2g3z5si2db7rqg5bdily7m4sjyh9w6r3jnx3csvfaxyhp0";
-      }).outPath;
-      src = fetchurl {
-        url = "https://web.tecgraf.puc-rio.br/~lhf/ftp/lua/5.1/lmathx.tar.gz";
-        sha256 = "0sa553d0zlxhvpsmr4r7d841f16yq4wr3fg7i07ibxkz6yzxax51";
-      };
-    } else
-      if luaAtLeast "5.2" && luaOlder "5.3" then {
+  lmathx = prev.luaLib.overrideLuarocks prev.lmathx (
+    drv:
+    if luaAtLeast "5.1" && luaOlder "5.2" then
+      {
+        version = "20120430.51-1";
+        knownRockspec =
+          (fetchurl {
+            url = "mirror://luarocks/lmathx-20120430.51-1.rockspec";
+            sha256 = "148vbv2g3z5si2db7rqg5bdily7m4sjyh9w6r3jnx3csvfaxyhp0";
+          }).outPath;
+        src = fetchurl {
+          url = "https://web.tecgraf.puc-rio.br/~lhf/ftp/lua/5.1/lmathx.tar.gz";
+          sha256 = "0sa553d0zlxhvpsmr4r7d841f16yq4wr3fg7i07ibxkz6yzxax51";
+        };
+      }
+    else if luaAtLeast "5.2" && luaOlder "5.3" then
+      {
         version = "20120430.52-1";
-        knownRockspec = (fetchurl {
-          url = "mirror://luarocks/lmathx-20120430.52-1.rockspec";
-          sha256 = "14rd625sipakm72wg6xqsbbglaxyjba9nsajsfyvhg0sz8qjgdya";
-        }).outPath;
+        knownRockspec =
+          (fetchurl {
+            url = "mirror://luarocks/lmathx-20120430.52-1.rockspec";
+            sha256 = "14rd625sipakm72wg6xqsbbglaxyjba9nsajsfyvhg0sz8qjgdya";
+          }).outPath;
         src = fetchurl {
           url = "http://www.tecgraf.puc-rio.br/~lhf/ftp/lua/5.2/lmathx.tar.gz";
           sha256 = "19dwa4z266l2njgi6fbq9rak4rmx2fsx1s0p9sl166ar3mnrdwz5";
         };
-      } else
-        {
-          disabled = luaOlder "5.1" || luaAtLeast "5.5";
-          # works fine with 5.4 as well
-          postConfigure = ''
-            substituteInPlace ''${rockspecFilename} \
-              --replace 'lua ~> 5.3' 'lua >= 5.3, < 5.5'
-          '';
-        });
+      }
+    else
+      {
+        disabled = luaOlder "5.1" || luaAtLeast "5.5";
+        # works fine with 5.4 as well
+        postConfigure = ''
+          substituteInPlace ''${rockspecFilename} \
+            --replace 'lua ~> 5.3' 'lua >= 5.3, < 5.5'
+        '';
+      }
+  );
 
   lmpfrlib = prev.lmpfrlib.overrideAttrs (oa: {
     externalDeps = [
-      { name = "GMP"; dep = gmp; }
-      { name = "MPFR"; dep = mpfr; }
+      {
+        name = "GMP";
+        dep = gmp;
+      }
+      {
+        name = "MPFR";
+        dep = mpfr;
+      }
     ];
     unpackPhase = ''
       cp $src $(stripHash $src)
@@ -292,7 +323,10 @@ in
 
   lrexlib-pcre = prev.lrexlib-pcre.overrideAttrs (oa: {
     externalDeps = [
-      { name = "PCRE"; dep = pcre; }
+      {
+        name = "PCRE";
+        dep = pcre;
+      }
     ];
   });
 
@@ -328,7 +362,7 @@ in
     '';
   });
 
-  lua-resty-jwt = prev.lua-resty-jwt.overrideAttrs(oa: {
+  lua-resty-jwt = prev.lua-resty-jwt.overrideAttrs (oa: {
     src = fetchFromGitHub {
       owner = "cdbattags";
       repo = "lua-resty-jwt";
@@ -342,7 +376,9 @@ in
     buildInputs = oa.buildInputs ++ [
       zlib.dev
     ];
-    meta = oa.meta // { broken = luaOlder "5.1" || luaAtLeast "5.4"; };
+    meta = oa.meta // {
+      broken = luaOlder "5.1" || luaAtLeast "5.4";
+    };
   });
 
   luadbi-mysql = prev.luadbi-mysql.overrideAttrs (oa: {
@@ -367,7 +403,10 @@ in
 
   luadbi-sqlite3 = prev.luadbi-sqlite3.overrideAttrs (oa: {
     externalDeps = [
-      { name = "SQLITE"; dep = sqlite; }
+      {
+        name = "SQLITE";
+        dep = sqlite;
+      }
     ];
   });
 
@@ -376,14 +415,20 @@ in
       final.luasocket
     ];
     externalDeps = [
-      { name = "EVENT"; dep = libevent; }
+      {
+        name = "EVENT";
+        dep = libevent;
+      }
     ];
     meta.broken = luaOlder "5.1" || luaAtLeast "5.4";
   });
 
   luaexpat = prev.luaexpat.overrideAttrs (_: {
     externalDeps = [
-      { name = "EXPAT"; dep = expat; }
+      {
+        name = "EXPAT";
+        dep = expat;
+      }
     ];
   });
 
@@ -403,27 +448,45 @@ in
 
   lualdap = prev.lualdap.overrideAttrs (_: {
     externalDeps = [
-      { name = "LDAP"; dep = openldap; }
+      {
+        name = "LDAP";
+        dep = openldap;
+      }
     ];
   });
 
   luaossl = prev.luaossl.overrideAttrs (_: {
     externalDeps = [
-      { name = "CRYPTO"; dep = openssl; }
-      { name = "OPENSSL"; dep = openssl; }
+      {
+        name = "CRYPTO";
+        dep = openssl;
+      }
+      {
+        name = "OPENSSL";
+        dep = openssl;
+      }
     ];
   });
 
   luaposix = prev.luaposix.overrideAttrs (_: {
     externalDeps = [
-      { name = "CRYPT"; dep = libxcrypt; }
+      {
+        name = "CRYPT";
+        dep = libxcrypt;
+      }
     ];
   });
 
   luaprompt = prev.luaprompt.overrideAttrs (oa: {
     externalDeps = [
-      { name = "READLINE"; dep = readline; }
-      { name = "HISTORY"; dep = readline; }
+      {
+        name = "READLINE";
+        dep = readline;
+      }
+      {
+        name = "HISTORY";
+        dep = readline;
+      }
     ];
 
     nativeBuildInputs = oa.nativeBuildInputs ++ [ installShellFiles ];
@@ -436,11 +499,19 @@ in
   # As a nix user, use this derivation instead of "luarocks_bootstrap"
   luarocks = prev.luarocks.overrideAttrs (oa: {
 
-    nativeBuildInputs = oa.nativeBuildInputs ++ [ installShellFiles lua unzip ];
+    nativeBuildInputs = oa.nativeBuildInputs ++ [
+      installShellFiles
+      lua
+      unzip
+    ];
     # cmake is just to compile packages with "cmake" buildType, not luarocks itself
     dontUseCmakeConfigure = true;
 
-    propagatedBuildInputs = [ zip unzip cmake ];
+    propagatedBuildInputs = [
+      zip
+      unzip
+      cmake
+    ];
 
     postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       installShellCompletion --cmd luarocks \
@@ -462,19 +533,28 @@ in
 
   luasec = prev.luasec.overrideAttrs (oa: {
     externalDeps = [
-      { name = "OPENSSL"; dep = openssl; }
+      {
+        name = "OPENSSL";
+        dep = openssl;
+      }
     ];
   });
 
   luasql-sqlite3 = prev.luasql-sqlite3.overrideAttrs (oa: {
     externalDeps = [
-      { name = "SQLITE"; dep = sqlite; }
+      {
+        name = "SQLITE";
+        dep = sqlite;
+      }
     ];
   });
 
-  luasystem = prev.luasystem.overrideAttrs (oa: lib.optionalAttrs stdenv.hostPlatform.isLinux {
-    buildInputs = [ glibc.out ];
-  });
+  luasystem = prev.luasystem.overrideAttrs (
+    oa:
+    lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      buildInputs = [ glibc.out ];
+    }
+  );
 
   luazip = prev.luazip.overrideAttrs (oa: {
     buildInputs = oa.buildInputs ++ [
@@ -487,7 +567,7 @@ in
   #   meta.broken = true;
   # });
 
-  lua-yajl =  prev.lua-yajl.overrideAttrs (oa: {
+  lua-yajl = prev.lua-yajl.overrideAttrs (oa: {
     buildInputs = oa.buildInputs ++ [
       yajl
     ];
@@ -495,7 +575,10 @@ in
 
   luaunbound = prev.luaunbound.overrideAttrs (oa: {
     externalDeps = [
-      { name = "libunbound"; dep = unbound; }
+      {
+        name = "libunbound";
+        dep = unbound;
+      }
     ];
   });
 
@@ -510,7 +593,10 @@ in
       hash = "sha256-7mFn4dLgaxfAxtPFCc3VzcBx2HuywcZTYqCGTbaGS0k=";
     };
 
-    propagatedBuildInputs = oa.propagatedBuildInputs ++ [ cargo rustPlatform.cargoSetupHook ];
+    propagatedBuildInputs = oa.propagatedBuildInputs ++ [
+      cargo
+      rustPlatform.cargoSetupHook
+    ];
 
     # ld: symbol(s) not found for architecture arm64
     # clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
@@ -527,7 +613,10 @@ in
 
   luuid = prev.luuid.overrideAttrs (oa: {
     externalDeps = [
-      { name = "LIBUUID"; dep = libuuid; }
+      {
+        name = "LIBUUID";
+        dep = libuuid;
+      }
     ];
     # Trivial patch to make it work in both 5.1 and 5.2.  Basically just the
     # tiny diff between the two upstream versions placed behind an #if.
@@ -538,7 +627,7 @@ in
     patches = [
       ./luuid.patch
     ];
-    postConfigure =  ''
+    postConfigure = ''
       sed -Ei ''${rockspecFilename} -e 's|lua >= 5.2|lua >= 5.1,|'
     '';
     meta = oa.meta // {
@@ -547,20 +636,26 @@ in
     };
   });
 
-  lz-n  = prev.lz-n.overrideAttrs(oa: {
+  lz-n = prev.lz-n.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
+    nativeCheckInputs = [
+      final.nlua
+      final.busted
+    ];
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
       busted --lua=nlua
       runHook postCheck
-      '';
+    '';
   });
 
-  lze  = prev.lze.overrideAttrs(oa: {
+  lze = prev.lze.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
+    nativeCheckInputs = [
+      final.nlua
+      final.busted
+    ];
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
@@ -569,10 +664,12 @@ in
     '';
   });
 
-  neotest  = prev.neotest.overrideAttrs(oa: {
+  neotest = prev.neotest.overrideAttrs (oa: {
     doCheck = stdenv.hostPlatform.isLinux;
     nativeCheckInputs = oa.nativeCheckInputs ++ [
-      final.nlua final.busted neovim-unwrapped
+      final.nlua
+      final.busted
+      neovim-unwrapped
     ];
 
     checkPhase = ''
@@ -584,12 +681,15 @@ in
         -c "PlenaryBustedDirectory tests/ {sequential = true}"
 
       runHook postCheck
-      '';
+    '';
   });
 
-  haskell-tools-nvim  = prev.haskell-tools-nvim.overrideAttrs(oa: {
+  haskell-tools-nvim = prev.haskell-tools-nvim.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
+    nativeCheckInputs = [
+      final.nlua
+      final.busted
+    ];
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
@@ -608,7 +708,10 @@ in
 
   nvim-nio = prev.nvim-nio.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
+    nativeCheckInputs = [
+      final.nlua
+      final.busted
+    ];
 
     # upstream uses PlenaryBusted which is a pain to setup
     checkPhase = ''
@@ -665,10 +768,15 @@ in
       rm -rf deps/lua deps/libuv
     '';
 
-    buildInputs = [ libuv final.lua ];
+    buildInputs = [
+      libuv
+      final.lua
+    ];
 
-    nativeBuildInputs = [ pkg-config cmake ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+    nativeBuildInputs = [
+      pkg-config
+      cmake
+    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
   };
 
   luv = prev.luv.overrideAttrs (oa: {
@@ -678,7 +786,9 @@ in
 
     # Use system libuv instead of building local and statically linking
     luarocksConfig = lib.recursiveUpdate oa.luarocksConfig {
-      variables = { WITH_SHARED_LIBUV = "ON"; };
+      variables = {
+        WITH_SHARED_LIBUV = "ON";
+      };
     };
 
     # we unset the LUA_PATH since the hook erases the interpreter defaults (To fix)
@@ -715,7 +825,7 @@ in
   });
 
   mpack = prev.mpack.overrideAttrs (drv: {
-    buildInputs = (drv.buildInputs or []) ++ [ libmpack ];
+    buildInputs = (drv.buildInputs or [ ]) ++ [ libmpack ];
     env = {
       # the rockspec doesn't use the makefile so you may need to export more flags
       USE_SYSTEM_LUA = "yes";
@@ -723,12 +833,12 @@ in
     };
   });
 
-  nlua = prev.nlua.overrideAttrs(oa: {
+  nlua = prev.nlua.overrideAttrs (oa: {
 
     # patchShebang removes the nvim in nlua's shebang so we hardcode one
     postFixup = ''
       sed -i -e "1 s|.*|#\!${coreutils}/bin/env -S ${neovim-unwrapped}/bin/nvim -l|" "$out/bin/nlua"
-      '';
+    '';
     dontPatchShebangs = true;
   });
 
@@ -749,68 +859,87 @@ in
   });
 
   # upstream broken, can't be generated, so moved out from the generated set
-  readline = final.callPackage({ buildLuarocksPackage, fetchurl, luaAtLeast, luaOlder, lua, luaposix }:
-  buildLuarocksPackage ({
-    pname = "readline";
-    version = "3.2-0";
-    knownRockspec = (fetchurl {
-      url    = "mirror://luarocks/readline-3.2-0.rockspec";
-      sha256 = "1r0sgisxm4xd1r6i053iibxh30j7j3rcj4wwkd8rzkj8nln20z24";
-    }).outPath;
-    src = fetchurl {
-      # the rockspec url doesn't work because 'www.' is not covered by the certificate so
-      # I manually removed the 'www' prefix here
-      url    = "http://pjb.com.au/comp/lua/readline-3.2.tar.gz";
-      sha256 = "1mk9algpsvyqwhnq7jlw4cgmfzj30l7n2r6ak4qxgdxgc39f48k4";
-    };
+  readline = final.callPackage (
+    {
+      buildLuarocksPackage,
+      fetchurl,
+      luaAtLeast,
+      luaOlder,
+      lua,
+      luaposix,
+    }:
+    buildLuarocksPackage ({
+      pname = "readline";
+      version = "3.2-0";
+      knownRockspec =
+        (fetchurl {
+          url = "mirror://luarocks/readline-3.2-0.rockspec";
+          sha256 = "1r0sgisxm4xd1r6i053iibxh30j7j3rcj4wwkd8rzkj8nln20z24";
+        }).outPath;
+      src = fetchurl {
+        # the rockspec url doesn't work because 'www.' is not covered by the certificate so
+        # I manually removed the 'www' prefix here
+        url = "http://pjb.com.au/comp/lua/readline-3.2.tar.gz";
+        sha256 = "1mk9algpsvyqwhnq7jlw4cgmfzj30l7n2r6ak4qxgdxgc39f48k4";
+      };
 
-    luarocksConfig.variables = rec {
-      READLINE_INCDIR = "${readline.dev}/include";
-      HISTORY_INCDIR = READLINE_INCDIR;
-    };
-    unpackCmd = ''
-      unzip "$curSrc"
-      tar xf *.tar.gz
-    '';
+      luarocksConfig.variables = rec {
+        READLINE_INCDIR = "${readline.dev}/include";
+        HISTORY_INCDIR = READLINE_INCDIR;
+      };
+      unpackCmd = ''
+        unzip "$curSrc"
+        tar xf *.tar.gz
+      '';
 
-    propagatedBuildInputs = [
-      luaposix
-      readline.out
-    ];
+      propagatedBuildInputs = [
+        luaposix
+        readline.out
+      ];
 
-    meta = {
-      homepage = "https://pjb.com.au/comp/lua/readline.html";
-      description = "Interface to the readline library";
-      license.fullName = "MIT/X11";
-      broken = (luaOlder "5.1") || (luaAtLeast "5.5");
-    };
-  })) {};
+      meta = {
+        homepage = "https://pjb.com.au/comp/lua/readline.html";
+        description = "Interface to the readline library";
+        license.fullName = "MIT/X11";
+        broken = (luaOlder "5.1") || (luaAtLeast "5.5");
+      };
+    })
+  ) { };
 
-  rtp-nvim  = prev.rtp-nvim.overrideAttrs(oa: {
+  rtp-nvim = prev.rtp-nvim.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
+    nativeCheckInputs = [
+      final.nlua
+      final.busted
+    ];
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
       busted --lua=nlua
       runHook postCheck
-      '';
+    '';
   });
 
-  rustaceanvim  = prev.rustaceanvim.overrideAttrs(oa: {
+  rustaceanvim = prev.rustaceanvim.overrideAttrs (oa: {
     doCheck = lua.luaversion == "5.1";
-    nativeCheckInputs = [ final.nlua final.busted ];
+    nativeCheckInputs = [
+      final.nlua
+      final.busted
+    ];
     checkPhase = ''
       runHook preCheck
       export HOME=$(mktemp -d)
       busted --lua=nlua
       runHook postCheck
-      '';
+    '';
   });
 
   sqlite = prev.sqlite.overrideAttrs (drv: {
     doCheck = stdenv.hostPlatform.isLinux;
-    nativeCheckInputs = [ final.plenary-nvim neovim-unwrapped ];
+    nativeCheckInputs = [
+      final.plenary-nvim
+      neovim-unwrapped
+    ];
 
     # the plugin loads the library from either the LIBSQLITE env
     # or the vim.g.sqlite_clib_path variable.
@@ -849,7 +978,10 @@ in
       src = oa.src;
       hash = "sha256-sO2q4cmkJc6T4iyJUWpBfr2ISycS1cXAIO0ibMfzyIE=";
     };
-    nativeBuildInputs = oa.nativeBuildInputs ++ [ cargo rustPlatform.cargoSetupHook ];
+    nativeBuildInputs = oa.nativeBuildInputs ++ [
+      cargo
+      rustPlatform.cargoSetupHook
+    ];
   });
 
   tl = prev.tl.overrideAttrs ({
@@ -865,8 +997,9 @@ in
       hash = "sha256-ow0zefFFrU91Q2PJww2jtd6nqUjwXUtfQzjkzl/AXuo=";
     };
 
-    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin
-      (if lua.pkgs.isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua");
+    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin (
+      if lua.pkgs.isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua"
+    );
 
     nativeBuildInputs = oa.nativeBuildInputs ++ [
       cargo
@@ -895,13 +1028,16 @@ in
   });
 
   tree-sitter-norg = prev.tree-sitter-norg.overrideAttrs (oa: {
-    propagatedBuildInputs = let
-      # HACK: luarocks-nix puts rockspec build dependencies in the nativeBuildInputs,
-      # but that doesn't seem to work
-      lua = lib.head oa.propagatedBuildInputs;
-    in oa.propagatedBuildInputs ++ [
-      lua.pkgs.luarocks-build-treesitter-parser-cpp
-    ];
+    propagatedBuildInputs =
+      let
+        # HACK: luarocks-nix puts rockspec build dependencies in the nativeBuildInputs,
+        # but that doesn't seem to work
+        lua = lib.head oa.propagatedBuildInputs;
+      in
+      oa.propagatedBuildInputs
+      ++ [
+        lua.pkgs.luarocks-build-treesitter-parser-cpp
+      ];
   });
 
   tree-sitter-orgmode = prev.tree-sitter-orgmode.overrideAttrs (oa: {
@@ -933,7 +1069,6 @@ in
     '';
   });
 
-
   # aliases
   cjson = prev.lua-cjson;
 }
