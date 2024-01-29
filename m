From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] emscriptenPackages.libpng: init
Date: Mon, 29 Jan 2024 16:07:25 +0000
Message-ID: <284792.patch.58c495209638@nixpkgs.nixlore.dev>
In-Reply-To: <284792@nixpkgs.nixlore.dev>
References: <284792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284792/commits/58c4952096381261ef46c5d36b9f9ccff6cafdb0
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 3d0fb97b22ab..0244a3d5bce9 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -52,6 +52,26 @@ rec {
       '';
     });
 
+  libpng = (pkgs.libpng.override {
+    stdenv = pkgs.emscriptenStdenv;
+  }).overrideDerivation
+    (old: {
+      propagatedBuildInputs = [ zlib ];
+      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkg-config ];
+
+      configurePhase = ''
+        HOME=$TMPDIR
+        mkdir -p .emscriptencache
+        export EM_CACHE=$(pwd)/.emscriptencache
+
+        export CPPFLAGS=`pkg-config --cflags zlib`
+        export LDFLAGS=`pkg-config --libs zlib`
+
+        emconfigure ./configure --prefix=$out --disable-shared --enable-static
+      '';
+      doCheck = false;
+    });
+
   libxml2 = (pkgs.libxml2.override {
     stdenv = emscriptenStdenv;
     pythonSupport = false;
