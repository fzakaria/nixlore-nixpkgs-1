From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_haskellPackages.mkDerivation:_use_patch(1)_--binary?= =?utf-8?q?_against_hackage_revisions_huauheghufaefugihae=C3=9Fuifgahefqui?= =?utf-8?q?fgahe?=
Date: Sat, 06 Jan 2024 23:04:14 +0000
Message-ID: <279248.patch.5ecd08758af8@nixpkgs.nixlore.dev>
In-Reply-To: <279248@nixpkgs.nixlore.dev>
References: <279248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279248/commits/5ecd08758af88f6cb62aef95bca1edd8244480f0
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-builder.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 1819b29da460..efedb3e38768 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -81,6 +81,11 @@ in
 , coreSetup ? false # Use only core packages to build Setup.hs.
 , useCpphs ? false
 , hardeningDisable ? null
+, # If true, use patch(1) with --binary which is useful if there's a disagreement
+  # in line endings between patch and patched file.
+  # By default, this is enabled if a Hackage revision is applied, since Hackage
+  # converts cabal files to Windows-style line endings.
+  useBinaryPatchMode ? revision != null
 , enableSeparateBinOutput ? false
 , enableSeparateDataOutput ? false
 , enableSeparateDocOutput ? doHaddock
@@ -787,6 +792,11 @@ stdenv.mkDerivation ({
          ;
 
 }
+// optionalAttrs (args ? patchFlags || useBinaryPatchMode) {
+  patchFlags =
+    args.patchFlags or [ ]
+    ++ lib.optionals useBinaryPatchMode [ "--binary" ];
+}
 // optionalAttrs (args ? preCompileBuildDriver)  { inherit preCompileBuildDriver; }
 // optionalAttrs (args ? postCompileBuildDriver) { inherit postCompileBuildDriver; }
 // optionalAttrs (args ? preUnpack)              { inherit preUnpack; }
