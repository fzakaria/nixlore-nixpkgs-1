From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lua-language-server-3.13.4
Date: Tue, 24 Dec 2024 17:26:47 +0000
Message-ID: <367960.c2561306539@nixpkgs.nixlore.dev>
In-Reply-To: <367960@nixpkgs.nixlore.dev>
References: <367960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367960#issuecomment-2561306539
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/by-name/lu/lua-language-server/package.nix b/pkgs/by-name/lu/lua-language-server/package.nix
index 3f9af92410de..a3f71e4653c4 100644
--- a/pkgs/by-name/lu/lua-language-server/package.nix
+++ b/pkgs/by-name/lu/lua-language-server/package.nix
@@ -47,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace 3rd/bee.lua/test/test.lua \
         --replace-fail 'require "test_filewatch"' ""
 
+      # hack for compiling the old vendored fmt libraries with clang
+      # error: std::copy is not in namespace std;
+      sed -i 1i'#include <memory>' $(find 3rd -name color.h)
+
       # flaky tests on linux
       # https://github.com/LuaLS/lua-language-server/issues/2926
       substituteInPlace test/tclient/init.lua \
```
