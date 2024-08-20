From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.6.4 -> 2024.8.0
Date: Tue, 20 Aug 2024 13:55:48 +0000
Message-ID: <330137.c2298926639@nixpkgs.nixlore.dev>
In-Reply-To: <330137@nixpkgs.nixlore.dev>
References: <330137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330137#issuecomment-2298926639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the following diff and it didn't change much about the error:
```diff
diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 56021fd0e794..6b70cc1eca6c 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -3,7 +3,7 @@
 , cargo
 , copyDesktopItems
 , dbus
-, electron_31
+, electron_31-bin
 , fetchFromGitHub
 , glib
 , gnome-keyring
@@ -15,6 +15,7 @@
 , moreutils
 , napi-rs-cli
 , nodejs_20
+, node-gyp
 , patchutils_0_4_2
 , pkg-config
 , python3
@@ -26,7 +27,7 @@
 let
   description = "Secure and free password manager for all of your devices";
   icon = "bitwarden";
-  electron = electron_31;
+  electron = electron_31-bin;
 in buildNpmPackage rec {
   pname = "bitwarden-desktop";
   version = "2024.7.1";
@@ -76,6 +77,7 @@
     makeWrapper
     moreutils
     napi-rs-cli
+    node-gyp
     pkg-config
     (python3.withPackages (ps: with ps; [ setuptools ]))
     rustc
@@ -95,6 +97,12 @@
       exit 1
     fi

+    pushd node_modules/argon2
+    node-gyp rebuild
+    popd
+
     pushd apps/desktop/desktop_native/napi
     npm run build
     popd
```
```
bitwarden-desktop> ++++ pushd node_modules/argon2
bitwarden-desktop> ~/source/node_modules/argon2 ~/source
bitwarden-desktop> ++++ node-gyp rebuild
bitwarden-desktop> gyp info it worked if it ends with ok
bitwarden-desktop> gyp info using node-gyp@10.2.0
bitwarden-desktop> gyp info using node@20.15.1 | linux | x64
bitwarden-desktop> gyp info find Python using Python version 3.12.4 found at "/nix/store/rmrkp5iadkg0dzgps9wb228aq959hnq2-python3-3.12.4-env/bin/python3.12"
bitwarden-desktop> gyp info spawn /nix/store/rmrkp5iadkg0dzgps9wb228aq959hnq2-python3-3.12.4-env/bin/python3.12
bitwarden-desktop> gyp info spawn args [
bitwarden-desktop> gyp info spawn args '/nix/store/pslsr30p3lfi69s4p04sgdqg1cibj2va-node-gyp-10.2.0/lib/node_modules/node-gyp/gyp/gyp_main.py',
bitwarden-desktop> gyp info spawn args 'binding.gyp',
bitwarden-desktop> gyp info spawn args '-f',
bitwarden-desktop> gyp info spawn args 'make',
bitwarden-desktop> gyp info spawn args '-I',
bitwarden-desktop> gyp info spawn args '/build/source/node_modules/argon2/build/config.gypi',
bitwarden-desktop> gyp info spawn args '-I',
bitwarden-desktop> gyp info spawn args '/nix/store/pslsr30p3lfi69s4p04sgdqg1cibj2va-node-gyp-10.2.0/lib/node_modules/node-gyp/addon.gypi',
bitwarden-desktop> gyp info spawn args '-I',
bitwarden-desktop> gyp info spawn args '/nix/store/v14k93caffbf0xz2g7bqr964grxxqlmj-nodejs-20.15.1/include/node/common.gypi',
bitwarden-desktop> gyp info spawn args '-Dlibrary=shared_library',
bitwarden-desktop> gyp info spawn args '-Dvisibility=default',
bitwarden-desktop> gyp info spawn args '-Dnode_root_dir=/nix/store/v14k93caffbf0xz2g7bqr964grxxqlmj-nodejs-20.15.1',
bitwarden-desktop> gyp info spawn args '-Dnode_gyp_dir=/nix/store/pslsr30p3lfi69s4p04sgdqg1cibj2va-node-gyp-10.2.0/lib/node_modules/node-gyp',
bitwarden-desktop> gyp info spawn args '-Dnode_lib_file=/nix/store/v14k93caffbf0xz2g7bqr964grxxqlmj-nodejs-20.15.1/$(Configuration)/node.lib',
bitwarden-desktop> gyp info spawn args '-Dmodule_root_dir=/build/source/node_modules/argon2',
bitwarden-desktop> gyp info spawn args '-Dnode_engine=v8',
bitwarden-desktop> gyp info spawn args '--depth=.',
bitwarden-desktop> gyp info spawn args '--no-parallel',
bitwarden-desktop> gyp info spawn args '--generator-output',
bitwarden-desktop> gyp info spawn args 'build',
bitwarden-desktop> gyp info spawn args '-Goutput_dir=.'
bitwarden-desktop> gyp info spawn args ]
bitwarden-desktop> gyp info spawn make
bitwarden-desktop> gyp info spawn args [ 'BUILDTYPE=Release', '-C', 'build' ]
bitwarden-desktop> make: Entering directory '/build/source/node_modules/argon2/build'
bitwarden-desktop>   CC(target) Release/obj.target/libargon2/argon2/src/opt.o
bitwarden-desktop>   CC(target) Release/obj.target/libargon2/argon2/src/argon2.o
bitwarden-desktop>   CC(target) Release/obj.target/libargon2/argon2/src/blake2/blake2b.o
bitwarden-desktop>   CC(target) Release/obj.target/libargon2/argon2/src/core.o
bitwarden-desktop>   CC(target) Release/obj.target/libargon2/argon2/src/encoding.o
bitwarden-desktop>   CC(target) Release/obj.target/libargon2/argon2/src/thread.o
bitwarden-desktop> rm -f Release/obj.target/argon2.a Release/obj.target/argon2.a.ar-file-list; mkdir -p `dirname Release/obj.target/argon2.a`
bitwarden-desktop> ar crs Release/obj.target/argon2.a @Release/obj.target/argon2.a.ar-file-list
bitwarden-desktop> BFD: Release/obj.target/libargon2/argon2/src/opt.o: plugin needed to handle lto object
bitwarden-desktop>   COPY Release/argon2.a
bitwarden-desktop>   CXX(target) Release/obj.target/argon2/argon2_node.o
bitwarden-desktop>   SOLINK_MODULE(target) Release/obj.target/argon2.node
bitwarden-desktop>   COPY Release/argon2.node
bitwarden-desktop> make: Leaving directory '/build/source/node_modules/argon2/build'
bitwarden-desktop> gyp info ok
bitwarden-desktop> ++++ popd
bitwarden-desktop> ~/source
```
```
 ➜ ./result/bin/bitwarden
App threw an error during load
Error: /nix/store/lw0grjw4jfk7n2lf9vnw0xzxjxa5512v-bitwarden-desktop-2024.7.1/opt/Bitwarden/resources/app.asar.unpacked/node_modules/argon2/build/Release/argon2.node: undefined symbol: argon2_ctx
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2559)
    at Module._extensions..node (node:internal/modules/cjs/loader:1470:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2786)
    at Module.load (node:internal/modules/cjs/loader:1215:32)
    at Module._load (node:internal/modules/cjs/loader:1031:12)
    at c._load (node:electron/js2c/node_init:2:17025)
    at Module.require (node:internal/modules/cjs/loader:1240:19)
    at require (node:internal/modules/helpers:179:18)
    at load (/nix/store/lw0grjw4jfk7n2lf9vnw0xzxjxa5512v-bitwarden-desktop-2024.7.1/opt/Bitwarden/resources/app.asar/node_modules/node-gyp-build/node-gyp-build.js:22:10)
    at Object.<anonymous> (/nix/store/lw0grjw4jfk7n2lf9vnw0xzxjxa5512v-bitwarden-desktop-2024.7.1/opt/Bitwarden/resources/app.asar/node_modules/argon2/argon2.cjs:7:32)
A JavaScript error occurred in the main process
Uncaught Exception:
Error: /nix/store/lw0grjw4jfk7n2lf9vnw0xzxjxa5512v-bitwarden-desktop-2024.7.1/opt/Bitwarden/resources/app.asar.unpacked/node_modules/argon2/build/Release/argon2.node: undefined symbol: argon2_ctx
    at process.func [as dlopen] (node:electron/js2c/node_init:2:2559)
    at Module._extensions..node (node:internal/modules/cjs/loader:1470:18)
    at Object.func [as .node] (node:electron/js2c/node_init:2:2786)
    at Module.load (node:internal/modules/cjs/loader:1215:32)
    at Module._load (node:internal/modules/cjs/loader:1031:12)
    at c._load (node:electron/js2c/node_init:2:17025)
    at Module.require (node:internal/modules/cjs/loader:1240:19)
    at require (node:internal/modules/helpers:179:18)
    at load (/nix/store/lw0grjw4jfk7n2lf9vnw0xzxjxa5512v-bitwarden-desktop-2024.7.1/opt/Bitwarden/resources/app.asar/node_modules/node-gyp-build/node-gyp-build.js:22:10)
    at Object.<anonymous> (/nix/store/lw0grjw4jfk7n2lf9vnw0xzxjxa5512v-bitwarden-desktop-2024.7.1/opt/Bitwarden/resources/app.asar/node_modules/argon2/argon2.cjs:7:32)
[1367861:0820/155539.895297:ERROR:ozone_platform_x11.cc(245)] Missing X server or $DISPLAY
[1367861:0820/155539.895343:ERROR:env.cc(258)] The platform failed to initialize.  Exiting.
Segmentation fault (core dumped)
```
Edit: another attempt with ``npm run build`` with prebuildify packaged https://github.com/SuperSandro2000/nixpkgs/commit/07a6d89dd2a71f05683c957afd655953167ac59d which also didn't fix the error.....
