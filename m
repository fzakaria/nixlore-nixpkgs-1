From: "Vladimir Panteleev" <git@cy.md>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] john: build with SIMD support, fallback chain
Date: Sat, 20 Jul 2024 08:44:45 +0000
Message-ID: <328618.patch.66c8807f72c4@nixpkgs.nixlore.dev>
In-Reply-To: <328618@nixpkgs.nixlore.dev>
References: <328618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328618/commits/66c8807f72c427a2872f5e70ade97ccd569d4f63
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/john/default.nix | 60 +++++++++++++++++++++++++++-
 1 file changed, 59 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
index 439f1918844c..30c4ceced7ab 100644
--- a/pkgs/tools/security/john/default.nix
+++ b/pkgs/tools/security/john/default.nix
@@ -19,8 +19,38 @@
   ocl-icd,
   substituteAll,
   makeWrapper,
-}:
+  withSIMD ?
+    if stdenv.buildPlatform.isx86 then
+      [
+        "avx512bw"
+        "avx512f"
+        "avx2"
+        "xop"
+        "avx"
+        "sse2"
+        false
+      ]
+    else
+      [ false ],
+  withOpenMP ? [
+    true
+    false
+  ],
+  callPackage,
+}@args:
 
+let
+  toCString =
+    s:
+    "\""
+    + (lib.strings.escapeC [
+      "\""
+      "\\"
+      "\r"
+      "\n"
+    ] s)
+    + "\"";
+in
 stdenv.mkDerivation rec {
   pname = "john";
   version = "rolling-2404";
@@ -50,6 +80,17 @@ stdenv.mkDerivation rec {
     }' run/*.conf
   '';
 
+  # john has a "fallback chain" mechanism; whenever the john binary
+  # encounters that it is built for a SIMD target that is not supported
+  # by the current CPU, it can fall back to another binary that is not
+  # built to expect that feature, continuing until it eventually reaches
+  # a compatible binary. See:
+  # https://github.com/openwall/john/blob/bleeding-jumbo/src/packaging/build.sh
+  # https://github.com/openwall/john/blob/bleeding-jumbo/doc/README-DISTROS
+  # https://github.com/NixOS/nixpkgs/issues/328226
+  passthru.cpuFallback = (callPackage ./default.nix (args // { withSIMD = lib.tail withSIMD; }));
+  passthru.ompFallback = (callPackage ./default.nix (args // { withOpenMP = lib.tail withOpenMP; }));
+
   preConfigure =
     ''
       cd src
@@ -61,9 +102,26 @@ stdenv.mkDerivation rec {
     + lib.optionalString withOpenCL ''
       python ./opencl_generate_dynamic_loader.py  # Update opencl_dynamic_loader.c
     '';
+  cppFlags =
+    [
+      # To run a fallback, john execs "${JOHN_SYSTEMWIDE_EXEC}/${XXX_FALLBACK_BINARY}"
+      "-DJOHN_SYSTEMWIDE_EXEC=${lib.escapeShellArg (toCString "")}"
+    ]
+    ++ (lib.optionals (lib.tail withSIMD != [ ]) [
+      "-DCPU_FALLBACK"
+      "-DCPU_FALLBACK_BINARY=${lib.escapeShellArg (toCString "${lib.removePrefix "/" passthru.cpuFallback}/bin/john")}"
+    ])
+    ++ (lib.optionals (lib.tail withOpenMP != [ ]) [
+      "-DOMP_FALLBACK"
+      "-DOMP_FALLBACK_BINARY=${lib.escapeShellArg (toCString "${lib.removePrefix "/" passthru.ompFallback}/bin/john")}"
+    ]);
+  __structuredAttrs = true;
   configureFlags = [
     "--disable-native-tests"
     "--with-systemwide"
+    (if lib.head withSIMD != false then "--enable-simd=${lib.head withSIMD}" else "--disable-simd")
+    (if lib.head withOpenMP then "--enable-openmp" else "--disable-openmp")
+    "CPPFLAGS=${builtins.concatStringsSep " " cppFlags}"
   ];
 
   buildInputs =
