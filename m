From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netsurf.libcss: fix build on GCC 14
Date: Tue, 25 Mar 2025 22:39:14 +0000
Message-ID: <393228.patch.52689b52ef5d@nixpkgs.nixlore.dev>
In-Reply-To: <393228@nixpkgs.nixlore.dev>
References: <393228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393228/commits/52689b52ef5d7ad58b0354d51a5275f0184931e5
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/netsurf/libcss.nix    | 20 +++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/applications/networking/browsers/netsurf/libcss.nix b/pkgs/applications/networking/browsers/netsurf/libcss.nix
index c6c1de45fe75..df87bdfea90d 100644
--- a/pkgs/applications/networking/browsers/netsurf/libcss.nix
+++ b/pkgs/applications/networking/browsers/netsurf/libcss.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   perl,
   pkg-config,
   buildsystem,
@@ -18,6 +19,23 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-LfIVu+w01R1gwaBLAbLfTV0Y9RDx86evS4DN21ZxFU4=";
   };
 
+  patches = [
+    # select: computed: Squash -Wcalloc-transposed-args (gcc-14)
+    # remove on next release
+    (fetchpatch {
+      name = "fix-calloc-transposed-args-computed.patch";
+      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=0541e18b442d2f46abc0f0b09e0db950e1b657e5";
+      hash = "sha256-6nrT1S1E+jU6UDr3BZo9GH8jcSiIwTNLnmI1rthhhws=";
+    })
+    # select: select: Squash -Wcalloc-transposed-args (gcc-14)
+    # remove on next release
+    (fetchpatch {
+      name = "fix-calloc-transposed-args-select.patch";
+      url = "https://source.netsurf-browser.org/libcss.git/patch/?id=8619d09102d6cc34d63fe87195c548852fc93bf4";
+      hash = "sha256-Clkhw/n/+NQR/T8Gi+2Lc1Neq5dWsNKM8RqieYuTnzQ=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
@@ -37,6 +55,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Wno-error=${if stdenv.cc.isGNU then "maybe-uninitialized" else "uninitialized"}"
   ];
 
+  enableParallelBuilding = true;
+
   meta = {
     homepage = "https://www.netsurf-browser.org/projects/libcss/";
     description = "Cascading Style Sheets library for netsurf browser";
