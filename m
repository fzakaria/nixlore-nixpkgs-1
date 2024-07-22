From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emscriptenPackages.boost: init
Date: Mon, 22 Jul 2024 14:58:47 +0000
Message-ID: <329178.patch.a63bb93e844c@nixpkgs.nixlore.dev>
In-Reply-To: <329178@nixpkgs.nixlore.dev>
References: <329178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329178/commits/a63bb93e844cb20dbd46b867383220dc5097cd90
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/emscripten-packages.nix | 46 +++++++++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index aafe1e3af0b1..9f7abef4948a 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -6,6 +6,51 @@ with pkgs;
 # https://github.com/NixOS/nixpkgs/pull/16208
 
 rec {
+  boost =
+    (pkgs.boost.override {
+      toolset = "emscripten";
+      enableStatic = true;
+      enableShared = false;
+      enableSingleThreaded = true;
+      enableMultiThreaded = false;
+      useMpi = false;
+      extraB2Args = [
+        ''cxxflags="-fdeclspec -Os"''
+        "address-model=32"
+        "--without-graph_parallel"
+        "--without-type_erasure"
+        "--prefix=${placeholder "out"}"
+        # The following boost libraries cause errors when building with emscripten
+        "--without-process"
+        "--without-contract"
+        "--without-container"
+        "--without-log"
+        "--without-json"
+        "--without-python"
+      ];
+    }).overrideAttrs
+      (old: {
+        pname = "emscripten-${lib.getName old}";
+        outputs = [
+          "out"
+          "dev"
+        ];
+        nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [
+          writableTmpDirAsHomeHook
+          emscripten
+        ];
+        configureScript = "emconfigure ${old.configureScript}";
+        doCheck = true;
+        checkPhase = ''
+          mkdir -p .emscriptencache
+          export EM_CACHE=$PWD/.emscriptencache
+          ${lib.getExe' emscripten "emcc"} -O2 -o example.js -I. libs/uuid/test/test_hash.cpp
+          ${lib.getExe nodejs} ./example.js
+          ${lib.getExe' emscripten "emcc"} -O2 -o example.js -I. libs/date_time/example/gregorian/localization.cpp
+          ${lib.getExe nodejs} ./example.js
+        '';
+      });
+
   json_c =
     (pkgs.json_c.override {
       stdenv = pkgs.emscriptenStdenv;
@@ -89,7 +134,6 @@ rec {
           echo "================= /testing libxml2 using node ================="
         '';
       });
-
   xmlmirror = pkgs.buildEmscriptenPackage rec {
     pname = "xmlmirror";
     version = "unstable-2016-06-05";
