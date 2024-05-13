From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] edk2: building of `antlr` and `dlg` should be built with native architecture.
Date: Mon, 13 May 2024 10:55:37 +0000
Message-ID: <311317.patch.560957bae1ee@nixpkgs.nixlore.dev>
In-Reply-To: <311317@nixpkgs.nixlore.dev>
References: <311317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311317/commits/560957bae1ee123b43d6534eebf2a5917a78e0a2
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should be built with native architecture
---
 pkgs/development/compilers/edk2/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
index 17151cf9f947..b448a9c51406 100644
--- a/pkgs/development/compilers/edk2/default.nix
+++ b/pkgs/development/compilers/edk2/default.nix
@@ -82,6 +82,13 @@ edk2 = stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" "fortify" ];
 
+  # Fix cross-compilation issue, use build cc/c++ for building antlr and dlg
+  postPatch = ''
+    substituteInPlace BaseTools/Source/C/VfrCompile/GNUmakefile \
+      --replace '$(MAKE) -C Pccts/antlr' '$(MAKE) -C Pccts/antlr CC=cc CXX=c++' \
+      --replace '$(MAKE) -C Pccts/dlg' '$(MAKE) -C Pccts/dlg CC=cc CXX=c++'
+  '';
+
   installPhase = ''
     mkdir -vp $out
     mv -v BaseTools $out
