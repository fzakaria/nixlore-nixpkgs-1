From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lua-language-server-3.13.4
Date: Tue, 24 Dec 2024 23:44:21 +0000
Message-ID: <367960.c2561492195@nixpkgs.nixlore.dev>
In-Reply-To: <367960@nixpkgs.nixlore.dev>
References: <367960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367960#issuecomment-2561492195
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perhaps better to just unvendor `fmt` and use the one in nixpkgs
use-nixpkgs-fmt.diff
```diff
diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
index 3f9af92410de..c861eb855584 100644
--- a/pkgs/by-name/lu/lua-language-server/package.nix
+++ b/pkgs/by-name/lu/lua-language-server/package.nix
@@ -8,8 +8,7 @@
   makeWrapper,
 
   # buildInputs
-  apple-sdk_11,
-  darwinMinVersionHook,
+  fmt,
   rsync,
 
   versionCheckHook,
@@ -33,12 +32,15 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    # aligned_alloc
-    apple-sdk_11
-    (darwinMinVersionHook "10.15")
-    rsync
-  ];
+  buildInputs =
+    [
+      fmt
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      rsync
+    ];
+
+  env.NIX_LDFLAGS = "-lfmt";
 
   postPatch =
     ''
@@ -47,6 +49,15 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace 3rd/bee.lua/test/test.lua \
         --replace-fail 'require "test_filewatch"' ""
 
+      # use nixpkgs fmt library
+      for d in 3rd/bee.lua 3rd/luamake/bee.lua
+      do
+        rm -r $d/3rd/fmt/*
+        touch $d/3rd/fmt/format.cc
+        substituteInPlace $d/bee/nonstd/format.h $d/bee/nonstd/print.h \
+          --replace-fail "include <3rd/fmt/fmt" "include <fmt"
+      done
+
       # flaky tests on linux
       # https://github.com/LuaLS/lua-language-server/issues/2926
       substituteInPlace test/tclient/init.lua \
```
