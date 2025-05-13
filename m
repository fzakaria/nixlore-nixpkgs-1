From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.polars: 1.27.1 -> 1.28.1
Date: Tue, 13 May 2025 16:01:46 +0000
Message-ID: <406783.patch.cb3f832d6c91@nixpkgs.nixlore.dev>
In-Reply-To: <406783@nixpkgs.nixlore.dev>
References: <406783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406783/commits/cb3f832d6c9199321016e8cadc5d5da2c9a487d1
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/polars/default.nix         | 42 +++++++------------
 1 file changed, 14 insertions(+), 28 deletions(-)

diff --git a/pkgs/development/python-modules/polars/default.nix b/pkgs/development/python-modules/polars/default.nix
index 5e82dbcf1641..7cb9dbfc8b43 100644
--- a/pkgs/development/python-modules/polars/default.nix
+++ b/pkgs/development/python-modules/polars/default.nix
@@ -17,46 +17,25 @@
   runCommand,
 
   mimalloc,
-  jemalloc,
-  rust-jemalloc-sys,
   # Another alternative is to try `mimalloc`
   polarsMemoryAllocator ? mimalloc, # polarsJemalloc,
-  polarsJemalloc ?
-    let
-      jemalloc' = rust-jemalloc-sys.override {
-        jemalloc = jemalloc.override {
-          # "libjemalloc.so.2: cannot allocate memory in static TLS block"
-
-          # https://github.com/pola-rs/polars/issues/5401#issuecomment-1300998316
-          disableInitExecTls = true;
-        };
-      };
-    in
-    assert builtins.elem "--disable-initial-exec-tls" jemalloc'.configureFlags;
-    jemalloc',
-
   polars,
   python,
+  nix-update-script,
 }:
 
 let
-  version = "1.27.1";
-
-  # Hide symbols to prevent accidental use
-  rust-jemalloc-sys = throw "polars: use polarsMemoryAllocator over rust-jemalloc-sys";
-  jemalloc = throw "polars: use polarsMemoryAllocator over jemalloc";
-in
-
-buildPythonPackage rec {
   pname = "polars";
-  inherit version;
-
+  version = "1.28.1";
   src = fetchFromGitHub {
     owner = "pola-rs";
     repo = "polars";
     tag = "py-${version}";
-    hash = "sha256-/VigBBjZglPleXB9jhWHtA+y7WixjboVbzslprZ/A98=";
+    hash = "sha256-jfmVVoFoj8MAt2TPOC2F8BLGKnijK2iNwec/PAivNIM=";
   };
+in
+buildPythonPackage {
+  inherit src version pname;
 
   # Do not type-check assertions because some of them use unstable features (`is_none_or`)
   postPatch = ''
@@ -67,7 +46,7 @@ buildPythonPackage rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-dbPhEMhfe8DZO1D8U+3W1goNK1TAVyLzXHwXzzRvASw=";
+    hash = "sha256-5IURp1dZuklanMF3gV95katpQAbX+VCg63GJb8d4gns=";
   };
 
   requiredSystemFeatures = [ "big-parallel" ];
@@ -134,6 +113,13 @@ buildPythonPackage rec {
     "polars"
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^(\\d+\\.\\d+\\.\\d+)$"
+    ];
+  };
+
   passthru.tests.dynloading-1 =
     runCommand "polars-dynloading-1"
       {
