From: "Slava Gorbunov" <slava@fizlesh.org.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable global cache for emscripten
Date: Thu, 26 Oct 2023 16:32:27 +0000
Message-ID: <263625.patch.bad03d8cb8ff@nixpkgs.nixlore.dev>
In-Reply-To: <263625@nixpkgs.nixlore.dev>
References: <263625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263625/commits/bad03d8cb8ff56e54503fe2a2128a04b1813df5a
X-GitHub-Login: sgrb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/emscripten/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
index 37ccb5f1a02b..828e38659fca 100644
--- a/pkgs/development/compilers/emscripten/default.nix
+++ b/pkgs/development/compilers/emscripten/default.nix
@@ -54,8 +54,6 @@ stdenv.mkDerivation rec {
     # fixes cmake support
     sed -i -e "s/print \('emcc (Emscript.*\)/sys.stderr.write(\1); sys.stderr.flush()/g" emcc.py
 
-    # disables cache in user home, use installation directory instead
-    sed -i '/^def/!s/root_is_writable()/True/' tools/config.py
     sed -i "/^def check_sanity/a\\  return" tools/shared.py
 
     echo "EMSCRIPTEN_ROOT = '$out/share/emscripten'" > .emscripten
