From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/lua: remove redundant doc
Date: Sun, 13 Jul 2025 20:16:19 +0000
Message-ID: <424906.patch.1780327b56ed@nixpkgs.nixlore.dev>
In-Reply-To: <424906@nixpkgs.nixlore.dev>
References: <424906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424906/commits/1780327b56ed3815bceba597ba7c5ce1148f3293
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I copied this from the python doc at the time and even then I found
those not useful. Referencing ~/.config/nix/nix.conf, /etc/nixos/configuration.nix or nix-env
seem counterproductive, it was redundant as well.
---
 doc/languages-frameworks/lua.section.md | 223 ++++++++----------------
 doc/redirects.json                      |  30 +---
 2 files changed, 83 insertions(+), 170 deletions(-)

diff --git a/doc/languages-frameworks/lua.section.md b/doc/languages-frameworks/lua.section.md
index f845bfd4498a..f64efdd53500 100644
--- a/doc/languages-frameworks/lua.section.md
+++ b/doc/languages-frameworks/lua.section.md
@@ -1,11 +1,13 @@
 # Lua {#lua}
 
-## Using Lua {#lua-userguide}
+## Lua Reference {#lua-reference}
+
+### Lua interpreters {#lua-interpreters}
 
-### Overview of Lua {#lua-overview}
+Versions 5.1, 5.2, 5.3 and 5.4 of the lua interpreter are available as
+respectively `lua5_1`, `lua5_2`, `lua5_3` and `lua5_4`. Luajit is available too.
+The attribute `lua` refers to the default nixpkgs interpreter.
 
-Several versions of the Lua interpreter are available: luajit, lua 5.1, 5.2, 5.3, 5.4.
-The attribute `lua` refers to the default interpreter, it is also possible to refer to specific versions, e.g. `lua5_2` refers to Lua 5.2.
 The Nix expressions for the interpreters can be found in
 `pkgs/development/interpreters/lua-5/default.nix`.
 
@@ -20,78 +22,95 @@ The main package set contains aliases to these package sets, e.g. `lua52Packages
 Note that nixpkgs patches the non-luajit interpreters to avoid referring to
 `/usr` and have `;;` (a [placeholder](https://www.lua.org/manual/5.1/manual.html#pdf-package.path) replaced with the default LUA_PATH) work correctly.
 
-### Installing Lua and packages {#installing-lua-and-packages}
 
-#### Lua environment defined in separate `.nix` file {#lua-environment-defined-in-separate-.nix-file}
+#### Attributes on lua interpreters packages {#attributes-on-lua-interpreters-packages}
 
-Create a file, e.g. `build.nix`, with the following expression
+Each interpreter has the following attributes:
+
+- `interpreter`. Alias for `${pkgs.lua}/bin/lua`.
+- `buildEnv`. Function to build lua interpreter environments with extra packages bundled together. See section *lua.buildEnv function* for usage and documentation.
+- `withPackages`. Simpler interface to `buildEnv`.
+- `pkgs`. Set of Lua packages for that specific interpreter. The package set can be modified by overriding the interpreter and passing `packageOverrides`.
+
+#### lua.withPackages function {#lua.withpackages-function}
+
+The `lua.withPackages` takes a function as an argument that is passed the set of lua packages and returns the list of packages to be included in the environment.
+Using the `withPackages` function, the previous example for the luafilesystem environment can be written like this:
 
 ```nix
-with import <nixpkgs> { };
-
-lua5_2.withPackages (
-  ps: with ps; [
-    busted
-    luafilesystem
-  ]
-)
+lua.withPackages (ps: [ ps.luafilesystem ])
 ```
 
-and install it in your profile with
+`withPackages` passes the correct package set for the specific interpreter version as an argument to the function. In the above example, `ps` equals `luaPackages`.
+But you can also easily switch to using `lua5_1`:
 
-```shell
-nix-env -if build.nix
+```nix
+lua5_1.withPackages (ps: [ ps.luafilesystem ])
 ```
-Now you can use the Lua interpreter, as well as the extra packages (`busted`,
-`luafilesystem`) that you added to the environment.
 
-#### Lua environment defined in `~/.config/nixpkgs/config.nix` {#lua-environment-defined-in-.confignixpkgsconfig.nix}
+Now, `ps` is set to `lua5_1.pkgs`, matching the version of the interpreter and
+this generates a lua interpreter able to load the luafilesystem module.
 
-If you prefer to, you could also add the environment as a package override to the Nixpkgs set, e.g.
-using `config.nix`,
+#### `buildLuarocksPackage` function {#buildluarockspackage-function}
 
+The `buildLuarocksPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-luarocks-package.nix`
+The following is an example:
 ```nix
 {
-  # ...
-
-  packageOverrides =
-    pkgs: with pkgs; {
-      myLuaEnv = lua5_2.withPackages (
-        ps: with ps; [
-          busted
-          luafilesystem
-        ]
-      );
+  luaposix = buildLuarocksPackage {
+    pname = "luaposix";
+    version = "34.0.4-1";
+
+    src = fetchurl {
+      url = "https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/luaposix-34.0.4-1.src.rock";
+      hash = "sha256-4mLJG8n4m6y4Fqd0meUDfsOb9RHSR0qa/KD5KCwrNXs=";
     };
+    disabled = (luaOlder "5.1") || (luaAtLeast "5.4");
+    propagatedBuildInputs = [
+      bit32
+      lua
+      std_normalize
+    ];
+
+    meta = {
+      homepage = "https://github.com/luaposix/luaposix/";
+      description = "Lua bindings for POSIX";
+      maintainers = with lib.maintainers; [
+        vyp
+        lblasc
+      ];
+      license.fullName = "MIT/X11";
+    };
+  };
 }
 ```
 
-and install it in your profile with
+The `buildLuarocksPackage` delegates most tasks to luarocks:
 
-```shell
-nix-env -iA nixpkgs.myLuaEnv
-```
-The environment is installed by referring to the attribute, and considering
-the `nixpkgs` channel was used.
+* it adds `luarocks` as an unpacker for `src.rock` files (zip files really).
+* `configurePhase` writes a temporary luarocks configuration file which location
+is exported via the environment variable `LUAROCKS_CONFIG`.
+* the `buildPhase` does nothing.
+* `installPhase` calls `luarocks make --deps-mode=none --tree $out` to build and
+install the package
+* In the `postFixup` phase, the `wrapLuaPrograms` bash function is called to
+  wrap all programs in the `$out/bin/*` directory to include `$PATH`
+  environment variable and add dependent libraries to script's `LUA_PATH` and
+  `LUA_CPATH`.
 
-#### Lua environment defined in `/etc/nixos/configuration.nix` {#lua-environment-defined-in-etcnixosconfiguration.nix}
+It accepts as arguments:
 
-For the sake of completeness, here's another example how to install the environment system-wide.
+* 'luarocksConfig': a nix value that directly maps to the luarocks config used during
+  the installation
+
+By default `meta.platforms` is set to the same value as the interpreter unless overridden otherwise.
+
+#### `buildLuaApplication` function {#buildluaapplication-function}
+
+The `buildLuaApplication` function is practically the same as `buildLuaPackage`.
+The difference is that `buildLuaPackage` by default prefixes the names of the packages with the version of the interpreter.
+Because with an application we're not interested in multiple version the prefix is dropped.
 
-```nix
-{
-  # ...
-
-  environment.systemPackages = with pkgs; [
-    (lua.withPackages (
-      ps: with ps; [
-        busted
-        luafilesystem
-      ]
-    ))
-  ];
-}
-```
 
 ### How to override a Lua package using overlays? {#how-to-override-a-lua-package-using-overlays}
 
@@ -205,100 +224,6 @@ within a `toLuaModule` call, for instance
 There is also the `buildLuaPackage` function that can be used when lua modules
 are not packaged for luarocks. You can see a few examples at `pkgs/top-level/lua-packages.nix`.
 
-## Lua Reference {#lua-reference}
-
-### Lua interpreters {#lua-interpreters}
-
-Versions 5.1, 5.2, 5.3 and 5.4 of the lua interpreter are available as
-respectively `lua5_1`, `lua5_2`, `lua5_3` and `lua5_4`. Luajit is available too.
-The Nix expressions for the interpreters can be found in `pkgs/development/interpreters/lua-5`.
-
-#### Attributes on lua interpreters packages {#attributes-on-lua-interpreters-packages}
-
-Each interpreter has the following attributes:
-
-- `interpreter`. Alias for `${pkgs.lua}/bin/lua`.
-- `buildEnv`. Function to build lua interpreter environments with extra packages bundled together. See section *lua.buildEnv function* for usage and documentation.
-- `withPackages`. Simpler interface to `buildEnv`.
-- `pkgs`. Set of Lua packages for that specific interpreter. The package set can be modified by overriding the interpreter and passing `packageOverrides`.
-
-#### `buildLuarocksPackage` function {#buildluarockspackage-function}
-
-The `buildLuarocksPackage` function is implemented in `pkgs/development/interpreters/lua-5/build-luarocks-package.nix`
-The following is an example:
-```nix
-{
-  luaposix = buildLuarocksPackage {
-    pname = "luaposix";
-    version = "34.0.4-1";
-
-    src = fetchurl {
-      url = "https://raw.githubusercontent.com/rocks-moonscript-org/moonrocks-mirror/master/luaposix-34.0.4-1.src.rock";
-      hash = "sha256-4mLJG8n4m6y4Fqd0meUDfsOb9RHSR0qa/KD5KCwrNXs=";
-    };
-    disabled = (luaOlder "5.1") || (luaAtLeast "5.4");
-    propagatedBuildInputs = [
-      bit32
-      lua
-      std_normalize
-    ];
-
-    meta = {
-      homepage = "https://github.com/luaposix/luaposix/";
-      description = "Lua bindings for POSIX";
-      maintainers = with lib.maintainers; [
-        vyp
-        lblasc
-      ];
-      license.fullName = "MIT/X11";
-    };
-  };
-}
-```
-
-The `buildLuarocksPackage` delegates most tasks to luarocks:
-
-* it adds `luarocks` as an unpacker for `src.rock` files (zip files really).
-* `configurePhase` writes a temporary luarocks configuration file which location
-is exported via the environment variable `LUAROCKS_CONFIG`.
-* the `buildPhase` does nothing.
-* `installPhase` calls `luarocks make --deps-mode=none --tree $out` to build and
-install the package
-* In the `postFixup` phase, the `wrapLuaPrograms` bash function is called to
-  wrap all programs in the `$out/bin/*` directory to include `$PATH`
-  environment variable and add dependent libraries to script's `LUA_PATH` and
-  `LUA_CPATH`.
-
-It accepts as arguments:
-
-* 'luarocksConfig': a nix value that directly maps to the luarocks config used during
-  the installation
-
-By default `meta.platforms` is set to the same value as the interpreter unless overridden otherwise.
-
-#### `buildLuaApplication` function {#buildluaapplication-function}
-
-The `buildLuaApplication` function is practically the same as `buildLuaPackage`.
-The difference is that `buildLuaPackage` by default prefixes the names of the packages with the version of the interpreter.
-Because with an application we're not interested in multiple version the prefix is dropped.
-
-#### lua.withPackages function {#lua.withpackages-function}
-
-The `lua.withPackages` takes a function as an argument that is passed the set of lua packages and returns the list of packages to be included in the environment.
-Using the `withPackages` function, the previous example for the luafilesystem environment can be written like this:
-
-```nix
-lua.withPackages (ps: [ ps.luafilesystem ])
-```
-
-`withPackages` passes the correct package set for the specific interpreter version as an argument to the function. In the above example, `ps` equals `luaPackages`.
-But you can also easily switch to using `lua5_1`:
-
-```nix
-lua5_1.withPackages (ps: [ ps.lua ])
-```
-
-Now, `ps` is set to `lua5_1.pkgs`, matching the version of the interpreter.
 
 ### Lua Contributing guidelines {#lua-contributing}
 
diff --git a/doc/redirects.json b/doc/redirects.json
index 4175d8ef4c91..8bbe41d1dee9 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -3027,7 +3027,7 @@
   "ex-buildGoModule": [
     "index.html#ex-buildGoModule"
   ],
-  "ssec-go-toolchain-versions" : [
+  "ssec-go-toolchain-versions": [
     "index.html#ssec-go-toolchain-versions"
   ],
   "buildGoModule-goModules-override": [
@@ -3453,24 +3453,6 @@
   "lua": [
     "index.html#lua"
   ],
-  "lua-userguide": [
-    "index.html#lua-userguide"
-  ],
-  "lua-overview": [
-    "index.html#lua-overview"
-  ],
-  "installing-lua-and-packages": [
-    "index.html#installing-lua-and-packages"
-  ],
-  "lua-environment-defined-in-separate-.nix-file": [
-    "index.html#lua-environment-defined-in-separate-.nix-file"
-  ],
-  "lua-environment-defined-in-.confignixpkgsconfig.nix": [
-    "index.html#lua-environment-defined-in-.confignixpkgsconfig.nix"
-  ],
-  "lua-environment-defined-in-etcnixosconfiguration.nix": [
-    "index.html#lua-environment-defined-in-etcnixosconfiguration.nix"
-  ],
   "how-to-override-a-lua-package-using-overlays": [
     "index.html#how-to-override-a-lua-package-using-overlays"
   ],
@@ -3487,7 +3469,11 @@
     "index.html#packaging-a-library-manually"
   ],
   "lua-reference": [
-    "index.html#lua-reference"
+    "index.html#lua-reference",
+    "index.html#lua-overview",
+    "index.html#lua-userguide",
+    "index.html#installing-lua-and-packages",
+    "index.html#lua-environment-defined-in-etcnixosconfiguration.nix"
   ],
   "lua-interpreters": [
     "index.html#lua-interpreters"
@@ -3502,7 +3488,9 @@
     "index.html#buildluaapplication-function"
   ],
   "lua.withpackages-function": [
-    "index.html#lua.withpackages-function"
+    "index.html#lua.withpackages-function",
+    "index.html#lua-environment-defined-in-.confignixpkgsconfig.nix",
+    "index.html#lua-environment-defined-in-separate-.nix-file"
   ],
   "lua-contributing": [
     "index.html#lua-contributing"
