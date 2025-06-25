From: "Gleb Dovzhenko" <dovjenko.g@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscripten: node_modules fix, cache location fix
Date: Wed, 25 Jun 2025 14:26:18 +0000
Message-ID: <419893.patch.c2618fc5e3c2@nixpkgs.nixlore.dev>
In-Reply-To: <419893@nixpkgs.nixlore.dev>
References: <419893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419893/commits/c2618fc5e3c2ee75261f57d6c6055e3f64beeb72
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix     | 11 +++++++++--
 pkgs/development/compilers/emscripten/locate_cache.sh |  1 +
 2 files changed, 10 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/emscripten/locate_cache.sh

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index c168f87ab64b..9a3ecc553c8e 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -114,15 +114,22 @@ stdenv.mkDerivation rec {
     cp -r . $appdir
     chmod -R +w $appdir
 
-    mkdir -p $appdir/node_modules
+    mkdir -p $appdir/node_modules/.bin
     cp -r ${nodeModules}/* $appdir/node_modules
+    cp -r ${nodeModules}/* $appdir/node_modules/.bin
+
+    cp ${./locate_cache.sh} $appdir/locate_cache.sh
+    chmod +x $appdir/locate_cache.sh
+
+    export EM_CACHE=$out/share/emscripten/cache
 
     mkdir -p $out/bin
     for b in em++ em-config emar embuilder.py emcc emcmake emconfigure emmake emranlib emrun emscons emsize; do
       makeWrapper $appdir/$b $out/bin/$b \
         --set NODE_PATH ${nodeModules} \
         --set EM_EXCLUSIVE_CACHE_ACCESS 1 \
-        --set PYTHON ${python3}/bin/python
+        --set PYTHON ${python3}/bin/python \
+        --run "source $appdir/locate_cache.sh"
     done
 
     # precompile libc (etc.) in all variants:
diff --git a/pkgs/development/compilers/emscripten/locate_cache.sh b/pkgs/development/compilers/emscripten/locate_cache.sh
new file mode 100644
index 000000000000..e8cab885d1be
--- /dev/null
+++ b/pkgs/development/compilers/emscripten/locate_cache.sh
@@ -0,0 +1 @@
+export EM_CACHE=${EM_CACHE:-"/tmp/$(basename $(realpath $(dirname $(which emcc))/..))_cache"}
