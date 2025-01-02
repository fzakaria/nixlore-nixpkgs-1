From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixVersions.git: 2.25.0pre20241101_2e5759e3 -> 2.26.0pre20250102_deb3533e
Date: Thu, 02 Jan 2025 17:12:22 +0000
Message-ID: <370305.patch.349de9ad5cf7@nixpkgs.nixlore.dev>
In-Reply-To: <370305@nixpkgs.nixlore.dev>
References: <370305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370305/commits/349de9ad5cf7fe89e71320513520cfb3f62e2560
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/common.nix  | 100 +++++++++++++-----
 pkgs/tools/package-management/nix/default.nix |   8 +-
 2 files changed, 78 insertions(+), 30 deletions(-)

diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
index 9732b8a98c04..4d1c555815c5 100644
--- a/pkgs/tools/package-management/nix/common.nix
+++ b/pkgs/tools/package-management/nix/common.nix
@@ -12,8 +12,10 @@ assert (hash == null) -> (src != null);
 let
   atLeast224 = lib.versionAtLeast version "2.24pre";
   atLeast225 = lib.versionAtLeast version "2.25pre";
+  atLeast226 = lib.versionAtLeast version "2.26pre";
 in
 { stdenv
+, Security
 , autoconf-archive
 , autoreconfHook
 , bash
@@ -24,11 +26,13 @@ in
 , busybox-sandbox-shell
 , bzip2
 , callPackage
+, cmake
 , coreutils
 , curl
 , darwin
-, docbook_xsl_ns
 , docbook5
+, docbook_xsl_ns
+, doxygen
 , editline
 , flex
 , git
@@ -45,19 +49,22 @@ in
 , libxslt
 , lowdown
 , lowdown-unsandboxed
-, toml11
 , man
 , mdbook
 , mdbook-linkcheck
-, nlohmann_json
+, meson
+, ninja
 , nixosTests
+, nlohmann_json
 , openssl
 , perl
-, python3
+, perlPackages
 , pkg-config
+, python3
 , rapidcheck
-, Security
+, rsync
 , sqlite
+, toml11
 , util-linuxMinimal
 , xz
 , enableDocumentation ? stdenv.buildPlatform.canExecute stdenv.hostPlatform
@@ -75,7 +82,7 @@ in
 , runCommand
 , pkgs
 }: let
-self = stdenv.mkDerivation {
+self = stdenv.mkDerivation (finalAttrs: {
   pname = "nix";
 
   version = "${version}${suffix}";
@@ -93,28 +100,44 @@ self = stdenv.mkDerivation {
     "shadowstack"
   ] ++ lib.optional stdenv.hostPlatform.isMusl "fortify";
 
-  nativeInstallCheckInputs = lib.optional atLeast224 [ git man ];
-
   nativeBuildInputs = [
     pkg-config
-    autoconf-archive
-    autoreconfHook
     bison
     flex
     jq
-  ] ++ lib.optionals enableDocumentation
-    (if atLeast224 then [
-      (lib.getBin lowdown-unsandboxed)
-      mdbook
-      mdbook-linkcheck
-    ] else [
-      libxslt
-      libxml2
-      docbook_xsl_ns
-      docbook5
-    ])
+  ]
+  ++ lib.optionals (enableDocumentation && atLeast226) [
+    doxygen
+    rsync
+  ]
+  ++ lib.optionals (enableDocumentation && atLeast225) [
+    python3
+  ]
+  ++ lib.optionals (enableDocumentation && atLeast224) [
+    (lib.getBin lowdown-unsandboxed)
+    mdbook
+    mdbook-linkcheck
+  ]
+  ++ lib.optionals (enableDocumentation && !atLeast224) [
+    libxslt
+    libxml2
+    docbook_xsl_ns
+    docbook5
+  ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     util-linuxMinimal
+  ]
+  ++ lib.optionals (!atLeast226) [
+    autoconf-archive
+    autoreconfHook
+  ]
+  ++ lib.optionals atLeast226 [
+    meson
+    ninja
+    cmake
+    perl
+    perlPackages.DBDSQLite
+    perlPackages.DBI
   ];
 
   buildInputs = [
@@ -134,8 +157,6 @@ self = stdenv.mkDerivation {
     libgit2
     toml11
     rapidcheck
-  ] ++ lib.optionals (atLeast225 && enableDocumentation) [
-    python3
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     Security
   ] ++ lib.optionals (stdenv.hostPlatform.isx86_64) [
@@ -185,6 +206,13 @@ self = stdenv.mkDerivation {
         --subst-var-by tar ${gnutar}/bin/tar \
         --subst-var-by tr ${coreutils}/bin/tr
       mv tmp/config.nix.in corepkgs/config.nix.in
+    '' +
+    # https://github.com/NixOS/nix/blob/442a2623e48357ff72c77bb11cf2cf06d94d2f90/packaging/dependencies.nix#L69-L83
+    lib.optionalString atLeast226 ''
+      case "$mesonBuildType" in
+      release|minsize) appendToVar mesonFlags "-Db_lto=true"  ;;
+      *)               appendToVar mesonFlags "-Db_lto=false" ;;
+      esac
     '';
 
   configureFlags = [
@@ -216,10 +244,29 @@ self = stdenv.mkDerivation {
   ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "PRECOMPILE_HEADERS=0"
     ++ lib.optional (stdenv.hostPlatform.isDarwin) "PRECOMPILE_HEADERS=1";
 
+  mesonBuildType = "release";
+  mesonFlags = lib.optionals atLeast226 [
+    (lib.mesonBool "doc-gen" enableDocumentation)
+    (lib.mesonEnable "tests:perl" (finalAttrs.doCheck && !stdenv.isDarwin))
+    (lib.mesonEnable "cpuid:nix-util" stdenv.hostPlatform.isx86_64)
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    (lib.mesonOption "sandbox-shell:nix-store" "${busybox-sandbox-shell}/bin/busybox")
+  ];
+  mesonCheckFlags = [ "--print-errorlogs" ];
+
   installFlags = [ "sysconfdir=$(out)/etc" ];
 
-  doInstallCheck = true;
+  doCheck = atLeast226;
+  nativeCheckInputs =
+    finalAttrs.nativeInstallCheckInputs
+    ++ lib.optionals (atLeast226 && !stdenv.isDarwin) [
+      perlPackages.Test2Harness
+    ];
+  preCheck = finalAttrs.preInstallCheck;
+
+  doInstallCheck = !atLeast226;
   installCheckTarget = if atLeast224 then "installcheck" else null;
+  nativeInstallCheckInputs = lib.optionals atLeast224 [ git man ];
 
   # socket path becomes too long otherwise
   preInstallCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -236,7 +283,8 @@ self = stdenv.mkDerivation {
   '' # TODO: investigate why this broken
   + lib.optionalString (atLeast224 && stdenv.hostPlatform.system == "aarch64-linux") ''
     echo "exit 0" > tests/functional/flakes/show.sh
-  '' + ''
+  ''
+  + ''
     # nixStatic otherwise does not find its man pages in tests.
     export MANPATH=$man/share/man:$MANPATH
   '';
@@ -303,5 +351,5 @@ self = stdenv.mkDerivation {
     outputsToInstall = [ "out" ] ++ optional enableDocumentation "man";
     mainProgram = "nix";
   };
-};
+});
 in self
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 58c1d47c78a7..566fb44b6fe2 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -185,13 +185,13 @@ in lib.makeExtensible (self: ({
   };
 
   git = common rec {
-    version = "2.25.0";
-    suffix = "pre20241101_${lib.substring 0 8 src.rev}";
+    version = "2.26.0";
+    suffix = "pre20250102_${lib.substring 0 8 src.rev}";
     src = fetchFromGitHub {
       owner = "NixOS";
       repo = "nix";
-      rev = "2e5759e3778c460efc5f7cfc4cb0b84827b5ffbe";
-      hash = "sha256-E1Sp0JHtbD1CaGO3UbBH6QajCtOGqcrVfPSKL0n63yo=";
+      rev = "442a2623e48357ff72c77bb11cf2cf06d94d2f90";
+      hash = "sha256-cSQSHdsCEvkkX3i3YfyC+ze1Jk60+cT7ySY+J31hODU=";
     };
     self_attribute_name = "git";
   };
