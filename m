From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yosys: cleanup
Date: Thu, 10 Apr 2025 07:59:32 +0000
Message-ID: <397611.patch.4d18d2d1ce3a@nixpkgs.nixlore.dev>
In-Reply-To: <397611@nixpkgs.nixlore.dev>
References: <397611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397611/commits/4d18d2d1ce3ab662c9d6214d6f4f5e6e0c9ac7db
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yosys/package.nix | 90 +++++++++++++++++++------------
 1 file changed, 57 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 708d1fd40d10..9561e2a40523 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -1,24 +1,34 @@
 {
-  stdenv,
   lib,
-  bison,
-  boost,
+  stdenv,
   fetchFromGitHub,
+
+  # nativeBuildInputs
+  bison,
   flex,
-  gtkwave,
-  libffi,
-  makeWrapper,
   pkg-config,
+
+  # propagatedBuildInputs
+  libffi,
   python3,
   readline,
-  symlinkJoin,
   tcl,
-  iverilog,
   zlib,
+  boost,
+
+  # tests
+  gtkwave,
+  iverilog,
+
+  # passthru
+  # plugins
+  symlinkJoin,
   yosys,
+  makeWrapper,
   yosys-bluespec,
   yosys-ghdl,
   yosys-symbiflow,
+  nix-update-script,
   enablePython ? true, # enable python binding
 }:
 
@@ -73,11 +83,6 @@ let
     ghdl = yosys-ghdl;
   } // (yosys-symbiflow);
 
-  boost_python = boost.override {
-    enablePython = true;
-    python = python3;
-  };
-
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "yosys";
@@ -105,22 +110,39 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   enableParallelBuilding = true;
-  nativeBuildInputs = [
-    pkg-config
-    bison
-    flex
-  ];
-  propagatedBuildInputs = [
-    tcl
-    readline
-    libffi
-    zlib
-    (python3.withPackages (
-      pp: with pp; [
-        click
-      ]
-    ))
-  ] ++ lib.optional enablePython boost_python;
+  nativeBuildInputs =
+    [
+      bison
+      flex
+      pkg-config
+    ]
+    ++ lib.optionals enablePython [
+      (python3.withPackages (
+        p: with p; [
+          pip
+          setuptools
+        ]
+      ))
+    ];
+
+  propagatedBuildInputs =
+    [
+      libffi
+      readline
+      tcl
+      zlib
+    ]
+    ++ lib.optionals enablePython [
+      (python3.withPackages (
+        pp: with pp; [
+          click
+        ]
+      ))
+      (boost.override {
+        enablePython = true;
+        python = python3;
+      })
+    ];
 
   makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
@@ -170,14 +192,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit withPlugins allPlugins;
+    updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Open RTL synthesis framework and tools";
     homepage = "https://yosyshq.net/yosys/";
-    license = licenses.isc;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/YosysHQ/yosys/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.isc;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
       shell
       thoughtpolice
       Luflosi
