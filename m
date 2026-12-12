From: =?utf-8?q?Miguel_Madrid-Menc=C3=ADa?= <miguel.madrid.mencia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meme-suite: adopt and modernize
Date: Sat, 12 Dec 2026 04:31:42 +0000
Message-ID: <601160.patch.7aed3203e904@nixpkgs.nixlore.dev>
In-Reply-To: <601160@nixpkgs.nixlore.dev>
References: <601160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601160/commits/7aed3203e904c4cfd9f1ba089e0fef5b0e66f4b0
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

Fix the perl wrapper scripts: bin/xstreme and several libexec
helpers (xstreme_html_to_tsv, meme-chip, ...) load File::Which,
HTML::Parser, HTML::Template, HTML::TreeBuilder, JSON and
XML::Simple at runtime, but the bare perl picked up in the build
environment carries none of them, so the binaries aborted outside
the nix store sandbox. Build with a perlPackages.perl.withPackages
perl so configure embeds it in the shebangs.

Enable doCheck with inetutils: make check calls hostname and the
builder has none. Upstream suite passes 192/192 on x86_64-linux
and aarch64-darwin.

Add passthru.tests running mast and fimo on the bundled crp
example motif.

Widen platforms to unix. Verified on x86_64-linux (builder NixOS)
and aarch64-darwin: meme -version prints 5.5.9, xstreme now
produces xstreme.tsv on both, readelf and otool show libxml2 and
libxslt from the store.

Assisted-by: OpenCode:qwen3.8-flash
---
 pkgs/by-name/me/meme-suite/package.nix | 104 ++++++++++++++++++++++---
 1 file changed, 95 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/me/meme-suite/package.nix b/pkgs/by-name/me/meme-suite/package.nix
index c456c2055ac4..648e56c21b05 100644
--- a/pkgs/by-name/me/meme-suite/package.nix
+++ b/pkgs/by-name/me/meme-suite/package.nix
@@ -1,32 +1,118 @@
 {
   lib,
+  runCommand,
   stdenv,
   fetchurl,
+  inetutils,
+  libxml2,
+  libxslt,
+  nix-update-script,
+  perlPackages,
   python3,
-  perl,
+  writeShellScript,
   zlib,
 }:
 
-stdenv.mkDerivation rec {
+let
+  # bin/xstreme and other wrappers are perl scripts that load these
+  # modules at runtime, so the perl configure embeds must carry them
+  perlWithPackages = perlPackages.perl.withPackages (
+    p: with p; [
+      FileWhich
+      HTMLParser
+      HTMLTemplate
+      HTMLTree
+      JSON
+      XMLSimple
+    ]
+  );
+in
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
-    perl
+    perlWithPackages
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
+  doCheck = true;
+  # MEME's own suite runs mast, which aborts without a hostname binary
+  nativeCheckInputs = [ inetutils ];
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
+      in
+      {
+        mast = runCommand "meme-suite-test-mast" { nativeBuildInputs = [ inetutils ]; } ''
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
