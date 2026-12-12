From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meme-suite: adopt and modernize
Date: Sat, 12 Dec 2026 04:31:42 +0000
Message-ID: <601160.patch.e9754ddbed7c@nixpkgs.nixlore.dev>
In-Reply-To: <601160@nixpkgs.nixlore.dev>
References: <601160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601160/commits/e9754ddbed7cd5495563acf00a899377b579d859
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package was orphaned since 8e77949010dd. Add mimame as maintainer.

Switch to finalAttrs style, add mainProgram, changelog and a
nix-update updateScript reading the release notes page. Enable
strictDeps and parallel building.

Link against nixpkgs libxml2 and libxslt: MEME only probes for
xml2-config and xslt-config, which current releases of those
packages no longer ship, so provide small stub scripts and pass
their paths through XML2_CONFIG and XSLT_CONFIG.

Add passthru.tests running mast and fimo on the bundled crp
example motif; mast additionally needs a hostname stub in the
builder.

Widen platforms to unix. Verified on x86_64-linux (builder NixOS)
and aarch64-darwin: meme -version prints 5.5.9, fimo finds the crp
motif at position 2 with p-value 0.00188 on both, tests pass on
both, readelf and otool show libxml2 and libxslt from the store.

Assisted-by: OpenCode:qwen3.8-flash
---
 pkgs/by-name/me/meme-suite/package.nix | 90 +++++++++++++++++++++++---
 1 file changed, 82 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/meme-suite/package.nix b/pkgs/by-name/me/meme-suite/package.nix
index c456c2055ac4..91a8279b2327 100644
--- a/pkgs/by-name/me/meme-suite/package.nix
+++ b/pkgs/by-name/me/meme-suite/package.nix
@@ -1,32 +1,106 @@
 {
   lib,
+  runCommand,
   stdenv,
   fetchurl,
-  python3,
+  libxml2,
+  libxslt,
+  nix-update-script,
   perl,
+  python3,
+  writeShellScript,
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "meme-suite";
   version = "5.5.9";
 
   src = fetchurl {
-    url = "https://meme-suite.org/meme-software/${version}/meme-${version}.tar.gz";
-    sha256 = "sha256-BAb7ex3Cf2qrPW06KezfYXu92UZpDPqXyiEpvCEL/RI=";
+    url = "https://meme-suite.org/meme-software/${finalAttrs.version}/meme-${finalAttrs.version}.tar.gz";
+    hash = "sha256-BAb7ex3Cf2qrPW06KezfYXu92UZpDPqXyiEpvCEL/RI=";
   };
 
-  buildInputs = [ zlib ];
   nativeBuildInputs = [
     perl
     python3
   ];
 
+  buildInputs = [
+    libxml2
+    libxslt
+    zlib
+  ];
+
+  strictDeps = true;
+  enableParallelBuilding = true;
+
+  xml2Config = writeShellScript "xml2-config" ''
+    case "$1" in
+      --version) echo "${libxml2.version}" ;;
+      --cflags) echo "-I${libxml2.dev}/include/libxml2" ;;
+      --libs) echo "-L${libxml2.out}/lib -lxml2" ;;
+    esac
+  '';
+
+  xsltConfig = writeShellScript "xslt-config" ''
+    case "$1" in
+      --version) echo "${libxslt.version}" ;;
+      --cflags) echo "-I${libxslt.dev}/include -I${libxml2.dev}/include/libxml2" ;;
+      --libs) echo "-L${libxslt.out}/lib -lxslt -L${libxml2.out}/lib -lxml2" ;;
+    esac
+  '';
+
+  # MEME only probes for xml2-config and xslt-config, which modern libxml2 and
+  # libxslt no longer ship, so point it at the system copies by hand.
+  configureFlags = [
+    "XML2_CONFIG=${finalAttrs.xml2Config}"
+    "XSLT_CONFIG=${finalAttrs.xsltConfig}"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url"
+        "https://meme-suite.org/meme/doc/release-notes.html"
+        "--version-regex"
+        "MEME version ([0-9]+\\.[0-9]+\\.[0-9]+)"
+      ];
+    };
+
+    tests =
+      let
+        sequences = builtins.toFile "meme-suite-test-sequences.fa" ''
+          >seq1
+          ACGTACGTTGGCCCAAAATTAAGGGCCCTTTACGTACGTTGGCCC
+        '';
+        motif = "${finalAttrs.finalPackage}/share/meme-${finalAttrs.version}/doc/examples/sample-dna-motif.meme";
+        # mast calls hostname to stamp its output and aborts without it
+        hostnameStub = runCommand "meme-suite-test-hostname" { } ''
+          mkdir -p $out/bin
+          printf '%s\n' '#!/bin/sh' 'echo nixbld' > $out/bin/hostname
+          chmod +x $out/bin/hostname
+        '';
+      in
+      {
+        mast = runCommand "meme-suite-test-mast" { nativeBuildInputs = [ hostnameStub ]; } ''
+          ${finalAttrs.finalPackage}/bin/mast ${motif} ${sequences} -oc $out >/dev/null
+          grep -q "<mast" $out/mast.xml
+        '';
+        fimo = runCommand "meme-suite-test-fimo" { } ''
+          ${finalAttrs.finalPackage}/bin/fimo --oc $out --thresh 1e-2 ${motif} ${sequences} >/dev/null
+          grep -q "crp" $out/fimo.tsv
+        '';
+      };
+  };
+
   meta = {
     description = "Motif-based sequence analysis tools";
     homepage = "https://meme-suite.org/meme/meme-software/";
+    changelog = "https://meme-suite.org/meme/doc/release-notes.html";
     license = lib.licenses.unfree;
-    maintainers = [ ];
-    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.mimame ];
+    mainProgram = "meme";
+    platforms = lib.platforms.unix;
   };
-}
+})
