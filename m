From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emscriptenPackages.mpfr: init
Date: Mon, 22 Jul 2024 13:46:48 +0000
Message-ID: <329163.patch.0348dd6101ba@nixpkgs.nixlore.dev>
In-Reply-To: <329163@nixpkgs.nixlore.dev>
References: <329163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329163/commits/0348dd6101bac7023eeb52b354f934eec8517aa3
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 33 ++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 84a23e4d0142..4a3521f79e8f 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -125,6 +125,39 @@ rec {
         '';
       });
 
+  mpfr =
+    (pkgs.mpfr.override {
+      stdenv = emscriptenStdenv;
+      gmp = gmp;
+    }).overrideAttrs
+      (old: {
+        outputs = [ "out" ];
+        propagatedBuildInputs = [ gmp ];
+        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
+          writableTmpDirAsHomeHook
+        ];
+        configureFlags = (old.configureFlags or [ ]) ++ [
+          "--disable-shared"
+          "--enable-static"
+          "--with-gmp=${gmp}"
+          "--prefix=${placeholder "out"}"
+        ];
+        configurePhase = ''
+          emconfigure ./configure $configureFlags
+        '';
+        buildPhase = ''
+          emmake make
+        '';
+        checkPhase = ''
+          emcc -O2 -o example.js examples/sample.c -I${lib.getDev gmp}/include -Isrc -L${lib.getDev gmp}/lib -Lsrc/.libs -lgmp -lmpfr
+          ${lib.getExe nodejs} ./example.js | grep -E '^Sum is 2.7182818284590452353602874713526624977572470936999595749669131e0$'
+        '';
+        installPhase = ''
+          mkdir $out
+          emmake make install
+        '';
+      });
+
   xmlmirror = pkgs.buildEmscriptenPackage rec {
     pname = "xmlmirror";
     version = "unstable-2016-06-05";
