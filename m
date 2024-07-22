From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emscriptenPackages.gmp: init
Date: Mon, 22 Jul 2024 13:46:47 +0000
Message-ID: <329163.patch.ae64fc22a31d@nixpkgs.nixlore.dev>
In-Reply-To: <329163@nixpkgs.nixlore.dev>
References: <329163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329163/commits/ae64fc22a31d5c26e0f4357b8c5063a88cf33eb5
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 35 ++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index aafe1e3af0b1..84a23e4d0142 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -6,6 +6,41 @@ with pkgs;
 # https://github.com/NixOS/nixpkgs/pull/16208
 
 rec {
+  gmp =
+    (pkgs.gmp.override {
+      stdenv = emscriptenStdenv;
+      cxx = true;
+    }).overrideAttrs
+      (old: {
+        outputs = [ "out" ];
+        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
+          writableTmpDirAsHomeHook
+          which
+        ];
+        configureFlags = lib.remove "ABI=64" (old.configureFlags or [ ]) ++ [
+          "--disable-shared"
+          "--enable-static"
+          "--host=wasm32"
+          "--prefix=${placeholder "out"}"
+        ];
+        configurePhase = ''
+          mkdir -p $PWD/.emscriptencache
+          export EM_CACHE=$PWD/.emscriptencache
+          emconfigure ./configure $configureFlags
+        '';
+        buildPhase = ''
+          emmake make
+        '';
+        checkPhase = ''
+          emcc -O2 -o example.js demos/isprime.c -I. -L.libs -lgmp
+          ${lib.getExe nodejs} ./example.js 23 42 | grep -E '^(23 is a prime|42 is composite)$'
+        '';
+        installPhase = ''
+          mkdir -p $out
+          emmake make install
+        '';
+      });
+
   json_c =
     (pkgs.json_c.override {
       stdenv = pkgs.emscriptenStdenv;
