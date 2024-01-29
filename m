From: "Tom Dohrmann" <erbse.13@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emscriptenPackages.freetype: init
Date: Mon, 29 Jan 2024 16:07:26 +0000
Message-ID: <284792.patch.68d9e63ee4d3@nixpkgs.nixlore.dev>
In-Reply-To: <284792@nixpkgs.nixlore.dev>
References: <284792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284792/commits/68d9e63ee4d3fbe665da293c456fe0f54b0a1379
X-GitHub-Login: Freax13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index 0244a3d5bce9..70e0440e84bc 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -14,6 +14,31 @@ rec {
       doCheck = false;
     });
 
+  freetype = (pkgs.freetype.override {
+    stdenv = pkgs.emscriptenStdenv;
+  }).overrideAttrs
+    (old: {
+      pname = "freetype";
+
+      propagatedBuildInputs = [ zlib bzip2 libpng ];
+      nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkg-config ];
+
+      configurePhase = ''
+        HOME=$TMPDIR
+        mkdir -p .emscriptencache
+        export EM_CACHE=$(pwd)/.emscriptencache
+
+        emconfigure ./configure \
+          --prefix=$out \
+          --bindir=$dev/bin \
+          --enable-freetype-config \
+          --build=${stdenv.hostPlatform.system} \
+          --host=wasm32 \
+          PKG_CONFIG_PATH="${libpng.dev}/lib/pkgconfig:$PKG_CONFIG_PATH"
+      '';
+      doCheck = false;
+    });
+
   json_c = (pkgs.json_c.override {
     stdenv = pkgs.emscriptenStdenv;
   }).overrideAttrs
