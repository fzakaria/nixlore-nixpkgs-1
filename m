From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix lints `Arg to lib.optional is a list` `*Flags not a list`
Date: Tue, 27 Aug 2024 16:16:24 +0000
Message-ID: <337743.patch.b71f7f54a636@nixpkgs.nixlore.dev>
In-Reply-To: <337743@nixpkgs.nixlore.dev>
References: <337743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337743/commits/b71f7f54a63646f33b08bfc04044d51e92b74a16
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.github.com/nix-community/nixpkgs-lint
---
 nixos/modules/services/monitoring/vmagent.nix               | 2 +-
 nixos/modules/services/networking/dhcpcd.nix                | 2 +-
 nixos/modules/services/web-servers/nginx/default.nix        | 2 +-
 nixos/modules/system/boot/systemd.nix                       | 2 +-
 pkgs/applications/editors/textadept/default.nix             | 4 ++--
 pkgs/applications/networking/browsers/ladybird/default.nix  | 2 +-
 pkgs/applications/networking/mullvad/mullvad.nix            | 2 +-
 pkgs/applications/networking/mullvad/openvpn.nix            | 6 +++---
 pkgs/applications/radio/pat/default.nix                     | 2 +-
 pkgs/applications/science/biology/bowtie2/default.nix       | 2 +-
 pkgs/by-name/c2/c2patool/package.nix                        | 2 +-
 pkgs/by-name/di/dim/package.nix                             | 2 +-
 pkgs/by-name/fr/frankenphp/package.nix                      | 2 +-
 pkgs/by-name/gh/ghciwatch/package.nix                       | 2 +-
 pkgs/by-name/kc/kcl/package.nix                             | 2 +-
 pkgs/by-name/kr/krun/package.nix                            | 2 +-
 pkgs/by-name/kt/ktls-utils/package.nix                      | 4 ++--
 pkgs/by-name/li/libclipboard/package.nix                    | 2 +-
 pkgs/by-name/li/libsignal-ffi/package.nix                   | 2 +-
 pkgs/by-name/mi/minijinja/package.nix                       | 2 +-
 pkgs/by-name/n8/n8n/package.nix                             | 2 +-
 pkgs/by-name/ni/nix-unit/package.nix                        | 2 +-
 pkgs/by-name/no/novops/package.nix                          | 2 +-
 pkgs/by-name/sp/spla/package.nix                            | 4 ++--
 pkgs/by-name/tp/tpnote/package.nix                          | 2 +-
 pkgs/by-name/xr/xr-hardware/package.nix                     | 2 +-
 pkgs/data/icons/papirus-icon-theme/default.nix              | 2 +-
 pkgs/development/compilers/gcc/patches/default.nix          | 2 +-
 pkgs/development/compilers/rust/rustc.nix                   | 2 +-
 pkgs/development/interpreters/php/generic.nix               | 2 +-
 pkgs/development/libraries/folly/default.nix                | 2 +-
 pkgs/development/libraries/lief/default.nix                 | 2 +-
 pkgs/development/libraries/opensubdiv/default.nix           | 2 +-
 pkgs/development/libraries/qt-5/modules/qtbase.nix          | 2 +-
 .../libraries/science/astronomy/indilib/default.nix         | 2 +-
 .../libraries/science/astronomy/indilib/indi-3rdparty.nix   | 2 +-
 pkgs/development/python-modules/bokeh/default.nix           | 2 +-
 pkgs/development/python-modules/e3-core/default.nix         | 2 +-
 pkgs/development/python-modules/inkex/default.nix           | 2 +-
 pkgs/development/python-modules/nose/default.nix            | 2 +-
 pkgs/development/python-modules/pandas/default.nix          | 2 +-
 pkgs/development/python-modules/pendulum/default.nix        | 2 +-
 pkgs/development/python-modules/uqbar/default.nix           | 4 ++--
 pkgs/development/tools/misc/astyle/default.nix              | 2 +-
 pkgs/development/tools/quick-lint-js/default.nix            | 2 +-
 pkgs/games/mudlet/default.nix                               | 2 +-
 pkgs/os-specific/linux/pam_mktemp/default.nix               | 2 +-
 pkgs/os-specific/linux/systemd/default.nix                  | 4 ++--
 pkgs/servers/search/groonga/default.nix                     | 2 +-
 pkgs/servers/shairport-sync/default.nix                     | 2 +-
 pkgs/servers/teleport/generic.nix                           | 2 +-
 pkgs/servers/x11/xorg/overrides.nix                         | 4 ++--
 pkgs/tools/bootloaders/refind/default.nix                   | 2 +-
 pkgs/tools/misc/lesspipe/default.nix                        | 2 +-
 pkgs/tools/networking/tcpdump/default.nix                   | 4 ++--
 pkgs/tools/security/cdxgen/default.nix                      | 2 +-
 pkgs/tools/virtualization/mkosi/default.nix                 | 2 +-
 57 files changed, 66 insertions(+), 66 deletions(-)

diff --git a/nixos/modules/services/monitoring/vmagent.nix b/nixos/modules/services/monitoring/vmagent.nix
index 4838e0709d09..2bad090dba9b 100644
--- a/nixos/modules/services/monitoring/vmagent.nix
+++ b/nixos/modules/services/monitoring/vmagent.nix
@@ -92,7 +92,7 @@ in {
         Restart = "on-failure";
         CacheDirectory = "vmagent";
         ExecStart = startCommandLine;
-        LoadCredential = lib.optional (cfg.remoteWrite.basicAuthPasswordFile != null) [
+        LoadCredential = lib.optionals (cfg.remoteWrite.basicAuthPasswordFile != null) [
           "remote_write_basic_auth_password:${cfg.remoteWrite.basicAuthPasswordFile}"
         ];
       };
diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
index a88ce0f1b5a5..e3f940f2aad2 100644
--- a/nixos/modules/services/networking/dhcpcd.nix
+++ b/nixos/modules/services/networking/dhcpcd.nix
@@ -236,7 +236,7 @@ in
         wants = [ "network.target" ];
         before = [ "network-online.target" ];
 
-        restartTriggers = optional (enableNTPService || cfg.runHook != "") [ exitHook ];
+        restartTriggers = optionals (enableNTPService || cfg.runHook != "") [ exitHook ];
 
         # Stopping dhcpcd during a reconfiguration is undesirable
         # because it brings down the network interfaces configured by
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index b5ff630a4d48..d18414890b19 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1295,7 +1295,7 @@ in
         # System Call Filtering
         SystemCallArchitectures = "native";
         SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" ]
-          ++ optional cfg.enableQuicBPF [ "bpf" ]
+          ++ optionals cfg.enableQuicBPF [ "bpf" ]
           ++ optionals ((cfg.package != pkgs.tengine) && (cfg.package != pkgs.openresty) && (!lib.any (mod: (mod.disableIPC or false)) cfg.package.modules)) [ "~@ipc" ];
       };
     };
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index bb6fcc1d38ce..8cf775089d47 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -143,7 +143,7 @@ let
       "systemd-bootctl.socket"
       "systemd-creds@.service"
       "systemd-creds.socket"
-    ] ++ lib.optional cfg.package.withTpm2Tss [
+    ] ++ lib.optionals cfg.package.withTpm2Tss [
       "systemd-pcrlock@.service"
       "systemd-pcrlock.socket"
     ] ++ [
diff --git a/pkgs/applications/editors/textadept/default.nix b/pkgs/applications/editors/textadept/default.nix
index 936361c84406..a86b463e0049 100644
--- a/pkgs/applications/editors/textadept/default.nix
+++ b/pkgs/applications/editors/textadept/default.nix
@@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
   ++ lib.optionals withCurses ncurses;
 
   cmakeFlags =
-     lib.optional withQt [ "-DQT=ON" ]
-  ++ lib.optional withCurses [ "-DCURSES=ON" "-DQT=OFF"];
+     lib.optionals withQt [ "-DQT=ON" ]
+  ++ lib.optionals withCurses [ "-DCURSES=ON" "-DQT=OFF"];
 
   preConfigure = ''
     mkdir -p $PWD/build/_deps
diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
index 2c610945e396..656fce56808d 100644
--- a/pkgs/applications/networking/browsers/ladybird/default.nix
+++ b/pkgs/applications/networking/browsers/ladybird/default.nix
@@ -144,7 +144,7 @@ stdenv.mkDerivation (finalAttrs: {
     simdutf
     skia
     woff2
-  ] ++ lib.optional stdenv.isLinux [
+  ] ++ lib.optionals stdenv.isLinux [
     qtwayland
   ] ++ lib.optionals stdenv.isDarwin [
     AppKit
diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
index b43881123a90..f4b82e2821ce 100644
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ b/pkgs/applications/networking/mullvad/mullvad.nix
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  checkFlags = "--skip=version_check";
+  checkFlags = [ "--skip=version_check" ];
 
   nativeBuildInputs = [
     pkg-config
diff --git a/pkgs/applications/networking/mullvad/openvpn.nix b/pkgs/applications/networking/mullvad/openvpn.nix
index 0dcfeaabf677..c558bbb44542 100644
--- a/pkgs/applications/networking/mullvad/openvpn.nix
+++ b/pkgs/applications/networking/mullvad/openvpn.nix
@@ -10,7 +10,7 @@
 
 openvpn.overrideAttrs (oldAttrs:
   let
-    inherit (lib) optional;
+    inherit (lib) optionals;
     fetchMullvadPatch = { commit, sha256 }: fetchpatch {
       url = "https://github.com/mullvad/openvpn/commit/${commit}.patch";
       inherit sha256;
@@ -31,7 +31,7 @@ openvpn.overrideAttrs (oldAttrs:
     ];
 
     buildInputs = oldAttrs.buildInputs or [ ]
-       ++ optional stdenv.isLinux [ libnl.dev ];
+       ++ optionals stdenv.isLinux [ libnl.dev ];
 
     configureFlags = [
       # Assignement instead of appending to make sure to use exactly the flags required by mullvad
@@ -52,7 +52,7 @@ openvpn.overrideAttrs (oldAttrs:
       "--disable-lz4"
       "--enable-comp-stub"
     ]
-    ++ optional stdenv.isLinux [
+    ++ optionals stdenv.isLinux [
       # Flags are based on https://github.com/mullvad/mullvadvpn-app-binaries/blob/main/Makefile#L35
       "--enable-dco" # requires libnl
       "--disable-iproute2"
diff --git a/pkgs/applications/radio/pat/default.nix b/pkgs/applications/radio/pat/default.nix
index 267be192f44f..197becdf3c3e 100644
--- a/pkgs/applications/radio/pat/default.nix
+++ b/pkgs/applications/radio/pat/default.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
     installShellFiles
   ];
 
-  buildInputs = lib.optional stdenv.isLinux [ libax25 ];
+  buildInputs = lib.optionals stdenv.isLinux [ libax25 ];
 
   # Needed by wl2k-go go module for libax25 to include support for Linux' AX.25 stack by linking against libax25.
   # ref: https://github.com/la5nta/wl2k-go/blob/abe3ae5bf6a2eec670a21672d461d1c3e1d4c2f3/transport/ax25/ax25.go#L11-L17
diff --git a/pkgs/applications/science/biology/bowtie2/default.nix b/pkgs/applications/science/biology/bowtie2/default.nix
index 576b46288c88..507dd1bb69aa 100644
--- a/pkgs/applications/science/biology/bowtie2/default.nix
+++ b/pkgs/applications/science/biology/bowtie2/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ tbb zlib python3 perl ];
 
-  cmakeFlags = lib.optional (!stdenv.hostPlatform.isx86) ["-DCMAKE_CXX_FLAGS=-I${finalAttrs.src}/third_party"];
+  cmakeFlags = lib.optionals (!stdenv.hostPlatform.isx86) ["-DCMAKE_CXX_FLAGS=-I${finalAttrs.src}/third_party"];
 
   # ctest fails because of missing dependencies between tests
   doCheck = false;
diff --git a/pkgs/by-name/c2/c2patool/package.nix b/pkgs/by-name/c2/c2patool/package.nix
index 92e501e9822d..c583d5192b4e 100644
--- a/pkgs/by-name/c2/c2patool/package.nix
+++ b/pkgs/by-name/c2/c2patool/package.nix
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage rec {
   ];
   buildInputs = [
     openssl
-  ] ++ lib.optional stdenv.isDarwin [
+  ] ++ lib.optionals stdenv.isDarwin [
     libiconv
     darwin.apple_sdk.frameworks.CoreServices
     darwin.apple_sdk.frameworks.Carbon
diff --git a/pkgs/by-name/di/dim/package.nix b/pkgs/by-name/di/dim/package.nix
index f7fe86ab9a98..55013b4175ba 100644
--- a/pkgs/by-name/di/dim/package.nix
+++ b/pkgs/by-name/di/dim/package.nix
@@ -77,7 +77,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [ sqlite ]
-    ++ lib.optional stdenv.isDarwin [
+    ++ lib.optionals stdenv.isDarwin [
       darwin.apple_sdk.frameworks.Security
       darwin.apple_sdk.frameworks.CoreServices
       darwin.apple_sdk.frameworks.SystemConfiguration
diff --git a/pkgs/by-name/fr/frankenphp/package.nix b/pkgs/by-name/fr/frankenphp/package.nix
index bbc8510d416d..ea29d95998ad 100644
--- a/pkgs/by-name/fr/frankenphp/package.nix
+++ b/pkgs/by-name/fr/frankenphp/package.nix
@@ -56,7 +56,7 @@ in buildGoModule rec {
     "-w"
     "-X 'github.com/caddyserver/caddy/v2.CustomVersion=FrankenPHP ${version} PHP ${phpUnwrapped.version} Caddy'"
     # pie mode is only available with pkgsMusl, it also automatically add -buildmode=pie to $GOFLAGS
-  ]  ++ (lib.optional pieBuild [ "-static-pie" ]);
+  ]  ++ (lib.optionals pieBuild [ "-static-pie" ]);
 
   preBuild = ''
     export CGO_CFLAGS="$(${phpConfig} --includes)"
diff --git a/pkgs/by-name/gh/ghciwatch/package.nix b/pkgs/by-name/gh/ghciwatch/package.nix
index b505e405e173..43dbdc43489e 100644
--- a/pkgs/by-name/gh/ghciwatch/package.nix
+++ b/pkgs/by-name/gh/ghciwatch/package.nix
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage rec {
 
   # integration tests are not run but the macros need this variable to be set
   GHC_VERSIONS = "";
-  checkFlags = "--test \"unit\"";
+  checkFlags = [ "--test" "unit" ];
 
   meta = with lib; {
     description = "Ghci-based file watching recompiler for Haskell development";
diff --git a/pkgs/by-name/kc/kcl/package.nix b/pkgs/by-name/kc/kcl/package.nix
index 84012a3a59bb..25ca46941dbc 100644
--- a/pkgs/by-name/kc/kcl/package.nix
+++ b/pkgs/by-name/kc/kcl/package.nix
@@ -33,7 +33,7 @@ buildGoModule rec {
   nativeBuildInputs = [ makeWrapper installShellFiles ];
 
   buildInputs = [ kclvm kclvm_cli ] ++ (
-    lib.optional stdenv.isDarwin [
+    lib.optionals stdenv.isDarwin [
       darwin.apple_sdk.frameworks.Security
       darwin.apple_sdk.frameworks.CoreServices
       darwin.apple_sdk.frameworks.SystemConfiguration
diff --git a/pkgs/by-name/kr/krun/package.nix b/pkgs/by-name/kr/krun/package.nix
index d851203a30fd..bcd5957248f8 100644
--- a/pkgs/by-name/kr/krun/package.nix
+++ b/pkgs/by-name/kr/krun/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage rec {
 
   # Allow for sommelier to be disabled as it can cause problems.
   wrapArgs = [
-    "--prefix PATH : ${lib.makeBinPath (lib.optional withSommelier [ sommelier ] ++ [ passt ])}"
+    "--prefix PATH : ${lib.makeBinPath (lib.optionals withSommelier [ sommelier ] ++ [ passt ])}"
   ];
 
   postFixup = ''
diff --git a/pkgs/by-name/kt/ktls-utils/package.nix b/pkgs/by-name/kt/ktls-utils/package.nix
index cee0ba119b41..89f37896f062 100644
--- a/pkgs/by-name/kt/ktls-utils/package.nix
+++ b/pkgs/by-name/kt/ktls-utils/package.nix
@@ -37,9 +37,9 @@ stdenv.mkDerivation rec {
 
   outputs = [ "out" "man" ];
 
-  configureFlags = lib.optional withSystemd [ "--with-systemd" ];
+  configureFlags = lib.optionals withSystemd [ "--with-systemd" ];
 
-  makeFlags = lib.optional withSystemd [ "unitdir=$(out)/lib/systemd/system" ];
+  makeFlags = lib.optionals withSystemd [ "unitdir=$(out)/lib/systemd/system" ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
index 1febf35d1c8f..8a0b85894468 100644
--- a/pkgs/by-name/li/libclipboard/package.nix
+++ b/pkgs/by-name/li/libclipboard/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [ libxcb libXau libXdmcp ]
-    ++ lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
+    ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
   nativeBuildInputs = [ cmake pkg-config ];
 
   cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix
index 458ca16aad1d..6dc2e1a30f5a 100644
--- a/pkgs/by-name/li/libsignal-ffi/package.nix
+++ b/pkgs/by-name/li/libsignal-ffi/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage rec {
     hash = "sha256-MFTTrIJ9+1NgaL9KD4t0KYR2feHow+HtyYXQWJgKilM=";
   };
 
-  buildInputs = lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];
 
   nativeBuildInputs = [
     protobuf
diff --git a/pkgs/by-name/mi/minijinja/package.nix b/pkgs/by-name/mi/minijinja/package.nix
index 635d593f2851..cb7f2f68d931 100644
--- a/pkgs/by-name/mi/minijinja/package.nix
+++ b/pkgs/by-name/mi/minijinja/package.nix
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage rec {
   # The tests relies on the presence of network connection
   doCheck = false;
 
-  cargoBuildFlags = "--bin minijinja-cli";
+  cargoBuildFlags = [ "--bin" "minijinja-cli" ];
 
   meta = with lib; {
     description = "Command Line Utility to render MiniJinja/Jinja2 templates";
diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index 11f59068bd55..d3bbd4d80cd9 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     node-gyp # required to build sqlite3 bindings
     cacert # required for rustls-native-certs (dependency of turbo build tool)
     makeWrapper
-  ] ++ lib.optional stdenv.isDarwin [ xcbuild ];
+  ] ++ lib.optionals stdenv.isDarwin [ xcbuild ];
 
   buildInputs = [
     nodejs
diff --git a/pkgs/by-name/ni/nix-unit/package.nix b/pkgs/by-name/ni/nix-unit/package.nix
index ddcf0c2a43a9..7e8e55405611 100644
--- a/pkgs/by-name/ni/nix-unit/package.nix
+++ b/pkgs/by-name/ni/nix-unit/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     # nlohmann_json can be only discovered via cmake files
     cmake
-  ] ++ lib.optional stdenv.cc.isClang [ clang-tools ];
+  ] ++ lib.optionals stdenv.cc.isClang [ clang-tools ];
 
   postInstall = ''
     wrapProgram "$out/bin/nix-unit" --prefix PATH : ${difftastic}/bin
diff --git a/pkgs/by-name/no/novops/package.nix b/pkgs/by-name/no/novops/package.nix
index 02f11dc208dd..0f0265b05233 100644
--- a/pkgs/by-name/no/novops/package.nix
+++ b/pkgs/by-name/no/novops/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl # required for openssl-sys
-  ] ++ lib.optional stdenv.isDarwin [
+  ] ++ lib.optionals stdenv.isDarwin [
     libiconv
     darwin.apple_sdk.frameworks.SystemConfiguration
   ];
diff --git a/pkgs/by-name/sp/spla/package.nix b/pkgs/by-name/sp/spla/package.nix
index eccf87258ace..3ecd109730b3 100644
--- a/pkgs/by-name/sp/spla/package.nix
+++ b/pkgs/by-name/sp/spla/package.nix
@@ -62,8 +62,8 @@ stdenv.mkDerivation rec {
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
   ]
-  ++ lib.optional (gpuBackend == "cuda") "-DSPLA_GPU_BACKEND=CUDA"
-  ++ lib.optional (gpuBackend == "rocm") [ "-DSPLA_GPU_BACKEND=ROCM" ]
+  ++ lib.optionals (gpuBackend == "cuda") [ "-DSPLA_GPU_BACKEND=CUDA" ]
+  ++ lib.optionals (gpuBackend == "rocm") [ "-DSPLA_GPU_BACKEND=ROCM" ]
   ;
 
   preFixup = ''
diff --git a/pkgs/by-name/tp/tpnote/package.nix b/pkgs/by-name/tp/tpnote/package.nix
index 9e8bdca66401..79ccc1b60682 100644
--- a/pkgs/by-name/tp/tpnote/package.nix
+++ b/pkgs/by-name/tp/tpnote/package.nix
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage rec {
 
   # The `tpnote` crate has no unit tests. All tests are in `tpnote-lib`.
   checkType = "debug";
-  cargoTestFlags = "--package tpnote-lib";
+  cargoTestFlags = [ "--package" "tpnote-lib" ];
   doCheck = true;
 
   meta = {
diff --git a/pkgs/by-name/xr/xr-hardware/package.nix b/pkgs/by-name/xr/xr-hardware/package.nix
index 0f9b9360d3c0..beb1bf57b4bc 100644
--- a/pkgs/by-name/xr/xr-hardware/package.nix
+++ b/pkgs/by-name/xr/xr-hardware/package.nix
@@ -19,7 +19,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontBuild = true;
 
   installTargets = "install_package";
-  installFlagsArray = "DESTDIR=${placeholder "out"}";
+  installFlags = [ "DESTDIR=${placeholder "out"}" ];
 
   passthru.updateScript = nix-update-script { };
 
diff --git a/pkgs/data/icons/papirus-icon-theme/default.nix b/pkgs/data/icons/papirus-icon-theme/default.nix
index fd1603e08d28..5b94cb686723 100644
--- a/pkgs/data/icons/papirus-icon-theme/default.nix
+++ b/pkgs/data/icons/papirus-icon-theme/default.nix
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation rec {
   propagatedBuildInputs = [
     breeze-icons
     hicolor-icon-theme
-  ] ++ lib.optional withElementary [
+  ] ++ lib.optionals withElementary [
     elementary-icon-theme
   ];
 
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 12aa57336f32..7fa659481973 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -332,7 +332,7 @@ in
    { commit = "1e961ed49b18e176c7457f53df2433421387c23b"; sha256 = "04dnqqs4qsvz4g8cq6db5id41kzys7hzhcaycwmc9rpqygs2ajwz"; }
    { commit = "e137c72d099f9b3b47f4cc718aa11eab14df1a9c"; sha256 = "1ms0dmz74yf6kwgjfs4d2fhj8y6mcp2n184r3jk44wx2xc24vgb2"; }])
 
-++ optional (is49 && !atLeast6) [
+++ optionals (is49 && !atLeast6) [
   # gcc-11 compatibility
   (fetchpatch {
     name = "gcc4-char-reload.patch";
diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index 509f255fda78..f6b1e9b00026 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -259,7 +259,7 @@ in stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ openssl ]
     ++ optionals stdenv.isDarwin [ libiconv Security zlib ]
     ++ optional (!withBundledLLVM) llvmShared.lib
-    ++ optional (useLLVM && !withBundledLLVM) [
+    ++ optionals (useLLVM && !withBundledLLVM) [
       llvmPackages.libunwind
       # Hack which is used upstream https://github.com/gentoo/gentoo/blob/master/dev-lang/rust/rust-1.78.0.ebuild#L284
       (runCommandLocal "libunwind-libgcc" {} ''
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 458804e2e51d..8e3ccc1e4d81 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -258,7 +258,7 @@ let
             ++ lib.optional valgrindSupport "--with-valgrind=${valgrind.dev}"
             ++ lib.optional ztsSupport "--enable-zts"
             ++ lib.optional staticSupport "--enable-static"
-            ++ lib.optional (!zendSignalsSupport) ["--disable-zend-signals"]
+            ++ lib.optional (!zendSignalsSupport) "--disable-zend-signals"
             ++ lib.optional zendMaxExecutionTimersSupport "--enable-zend-max-execution-timers"
 
 
diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
index 532fc4847715..64ab7320ff3f 100644
--- a/pkgs/development/libraries/folly/default.nix
+++ b/pkgs/development/libraries/folly/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     # see https://github.com/NixOS/nixpkgs/issues/144170
     "-DCMAKE_INSTALL_INCLUDEDIR=include"
     "-DCMAKE_INSTALL_LIBDIR=lib"
-  ] ++ lib.optional (stdenv.isDarwin && stdenv.isx86_64) [
+  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [
     "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13"
   ];
 
diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
index 1f7e8fdf2c49..3896af2043fa 100644
--- a/pkgs/development/libraries/lief/default.nix
+++ b/pkgs/development/libraries/lief/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     scikit-build-core
   ];
 
-  env.CXXFLAGS = toString (lib.optional stdenv.isDarwin [ "-faligned-allocation" "-fno-aligned-new" "-fvisibility=hidden" ]);
+  env.CXXFLAGS = toString (lib.optionals stdenv.isDarwin [ "-faligned-allocation" "-fno-aligned-new" "-fvisibility=hidden" ]);
 
   postBuild = ''
     pushd ../api/python
diff --git a/pkgs/development/libraries/opensubdiv/default.nix b/pkgs/development/libraries/opensubdiv/default.nix
index b5c2847fb9ba..68cb3dd4891a 100644
--- a/pkgs/development/libraries/opensubdiv/default.nix
+++ b/pkgs/development/libraries/opensubdiv/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     pkg-config
-  ] ++ lib.optional cudaSupport [
+  ] ++ lib.optionals cudaSupport [
     cudaPackages.cuda_nvcc
   ];
   buildInputs =
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index 7f3079d5add5..d837af4300f8 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -351,7 +351,7 @@ stdenv.mkDerivation (finalAttrs: ({
     ] ++ lib.optionals (mysqlSupport) [
       "-L" "${libmysqlclient}/lib"
       "-I" "${libmysqlclient}/include"
-    ] ++ lib.optional (withQttranslation && (qttranslations != null)) [
+    ] ++ lib.optionals (withQttranslation && (qttranslations != null)) [
       # depends on x11
       "-translationdir" "${qttranslations}/translations"
     ]
diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index 74bb75878f9a..a428dbe68553 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DCMAKE_INSTALL_LIBDIR=lib"
     "-DUDEVRULES_INSTALL_DIR=lib/udev/rules.d"
-  ] ++ lib.optional finalAttrs.finalPackage.doCheck [
+  ] ++ lib.optionals finalAttrs.finalPackage.doCheck [
     "-DINDI_BUILD_UNITTESTS=ON"
     "-DINDI_BUILD_INTEGTESTS=ON"
   ];
diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 6d19253bcce3..01398c24f546 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -75,7 +75,7 @@ let
             "-DRULES_INSTALL_DIR=lib/udev/rules.d"
             "-DINDI_DATA_DIR=share/indi/"
           ]
-          ++ lib.optional doCheck [
+          ++ lib.optionals doCheck [
             "-DINDI_BUILD_UNITTESTS=ON"
             "-DINDI_BUILD_INTEGTESTS=ON"
           ]
diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index bdd5665f5922..74a545e99154 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -119,7 +119,7 @@ buildPythonPackage rec {
   ];
 
   doCheck = false; # need more work
-  pytestFlagsArray = "tests/test_defaults.py";
+  pytestFlags = [ "tests/test_defaults.py" ];
   pythonImportsCheck = [ "bokeh" ];
   preCheck = ''
     cp -rv ''${src_test}/tests/* ./tests/
diff --git a/pkgs/development/python-modules/e3-core/default.nix b/pkgs/development/python-modules/e3-core/default.nix
index 3c001d39392a..5410948c8184 100644
--- a/pkgs/development/python-modules/e3-core/default.nix
+++ b/pkgs/development/python-modules/e3-core/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
       tqdm
       stevedore
     ]
-    ++ lib.optional stdenv.isLinux [
+    ++ lib.optionals stdenv.isLinux [
       # See setup.py:24. These are required only on Linux. Darwin has its own set
       # of requirements.
       psutil
diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index c796a0136953..053be2c4b370 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -68,7 +68,7 @@ buildPythonPackage {
       "test_extract_multiple"
       "test_lookup_and"
     ]
-    ++ lib.optional stdenv.isDarwin [
+    ++ lib.optionals stdenv.isDarwin [
       "test_image_extract"
       "test_path_number_nodes"
       "test_plotter" # Hangs
diff --git a/pkgs/development/python-modules/nose/default.nix b/pkgs/development/python-modules/nose/default.nix
index 308039cc61d7..23342ce8cfb8 100644
--- a/pkgs/development/python-modules/nose/default.nix
+++ b/pkgs/development/python-modules/nose/default.nix
@@ -22,7 +22,7 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  patches = lib.optional isPy3k [ ./0001-nose-python-3.12-fixes.patch ];
+  patches = lib.optionals isPy3k [ ./0001-nose-python-3.12-fixes.patch ];
 
   postPatch = ''
     substituteInPlace setup.py \
diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
index 3323c5c9a83b..19ab6fd99301 100644
--- a/pkgs/development/python-modules/pandas/default.nix
+++ b/pkgs/development/python-modules/pandas/default.nix
@@ -219,7 +219,7 @@ let
         # These tests are unreliable on aarch64-darwin. See https://github.com/pandas-dev/pandas/issues/38921.
         "test_rolling"
       ]
-      ++ lib.optional stdenv.is32bit [
+      ++ lib.optionals stdenv.is32bit [
         # https://github.com/pandas-dev/pandas/issues/37398
         "test_rolling_var_numerical_issues"
       ];
diff --git a/pkgs/development/python-modules/pendulum/default.nix b/pkgs/development/python-modules/pendulum/default.nix
index 627769ff18c8..2eaf988fd60b 100644
--- a/pkgs/development/python-modules/pendulum/default.nix
+++ b/pkgs/development/python-modules/pendulum/default.nix
@@ -67,7 +67,7 @@ buildPythonPackage rec {
       python-dateutil
       tzdata
     ]
-    ++ lib.optional (!isPyPy) [ time-machine ]
+    ++ lib.optionals (!isPyPy) [ time-machine ]
     ++ lib.optionals (pythonOlder "3.9") [
       backports-zoneinfo
       importlib-resources
diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
index 63eaa24ab4fb..07e3aec32ae7 100644
--- a/pkgs/development/python-modules/uqbar/default.nix
+++ b/pkgs/development/python-modules/uqbar/default.nix
@@ -56,11 +56,11 @@ buildPythonPackage rec {
       # graphviz output), check the graphviz_dot setting\x1b[39;49;00m"]
       "test_sphinx_style_latex"
     ]
-    ++ lib.optional (pythonAtLeast "3.11") [
+    ++ lib.optionals (pythonAtLeast "3.11") [
       # assert not '\x1b[91m/build/uqbar-0.7.0/tests/fake_package/enums.py:docstring
       "test_sphinx_style"
     ]
-    ++ lib.optional (pythonAtLeast "3.12") [
+    ++ lib.optionals (pythonAtLeast "3.12") [
       # https://github.com/josiah-wolf-oberholtzer/uqbar/issues/93
       "objects.get_vars"
     ];
diff --git a/pkgs/development/tools/misc/astyle/default.nix b/pkgs/development/tools/misc/astyle/default.nix
index 613209b3a988..3ff68cba5cc3 100644
--- a/pkgs/development/tools/misc/astyle/default.nix
+++ b/pkgs/development/tools/misc/astyle/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   # upstream repo includes a build/ directory
   cmakeBuildDir = "_build";
 
-  cmakeFlags = lib.optional asLibrary [
+  cmakeFlags = lib.optionals asLibrary [
     "-DBUILD_SHARED_LIBS=ON"
   ];
 
diff --git a/pkgs/development/tools/quick-lint-js/default.nix b/pkgs/development/tools/quick-lint-js/default.nix
index 86b76bf99c07..cc67d41f85b3 100644
--- a/pkgs/development/tools/quick-lint-js/default.nix
+++ b/pkgs/development/tools/quick-lint-js/default.nix
@@ -22,7 +22,7 @@ let
       # Temporary workaround for https://github.com/NixOS/nixpkgs/pull/108496#issuecomment-1192083379
       "-DCMAKE_SKIP_BUILD_RPATH=ON"
     ];
-    ninjaFlags = "quick-lint-js-build-tools";
+    ninjaFlags = [ "quick-lint-js-build-tools" ];
 
     installPhase = ''
       runHook preInstall
diff --git a/pkgs/games/mudlet/default.nix b/pkgs/games/mudlet/default.nix
index 78a7eb901c50..9e44ed705238 100644
--- a/pkgs/games/mudlet/default.nix
+++ b/pkgs/games/mudlet/default.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     qtmultimedia
     yajl
     discord-rpc
-  ] ++ lib.optional stdenv.isDarwin [
+  ] ++ lib.optionals stdenv.isDarwin [
     AppKit
   ];
 
diff --git a/pkgs/os-specific/linux/pam_mktemp/default.nix b/pkgs/os-specific/linux/pam_mktemp/default.nix
index 04ba58785efa..8c293d3f4af5 100644
--- a/pkgs/os-specific/linux/pam_mktemp/default.nix
+++ b/pkgs/os-specific/linux/pam_mktemp/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  patchFlags = "-p2";
+  patchFlags = [ "-p2" ];
 
   dontConfigure = true;
 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 8ea24064aa09..5c1a313479b7 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -238,9 +238,9 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-qRW92gPtACjk+ifptkw5mujhHlkCF56M3azGIjLiMKE=";
       revert = true;
     })
-  ] ++ lib.optional (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
+  ] ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu) [
     ./0018-timesyncd-disable-NSCD-when-DNSSEC-validation-is-dis.patch
-  ] ++ lib.optional stdenv.hostPlatform.isMusl (
+  ] ++ lib.optionals stdenv.hostPlatform.isMusl (
     let
       oe-core = fetchzip {
         url = "https://git.openembedded.org/openembedded-core/snapshot/openembedded-core-89b75b46371d5e9172cb496b461824d8551a2af5.tar.gz";
diff --git a/pkgs/servers/search/groonga/default.nix b/pkgs/servers/search/groonga/default.nix
index adcd4df02c3d..5318b5348ba2 100644
--- a/pkgs/servers/search/groonga/default.nix
+++ b/pkgs/servers/search/groonga/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     msgpack-c
   ] ++ lib.optionals lz4Support [
     lz4
-  ] ++ lib.optional zlibSupport [
+  ] ++ lib.optionals zlibSupport [
     zlib
   ] ++ lib.optionals suggestSupport [
     zeromq
diff --git a/pkgs/servers/shairport-sync/default.nix b/pkgs/servers/shairport-sync/default.nix
index a9043f65331d..13270ec60226 100644
--- a/pkgs/servers/shairport-sync/default.nix
+++ b/pkgs/servers/shairport-sync/default.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     # To achieve this, we coerce the output to a string to prevent
     # mkDerivation's splicing logic from kicking in.
     "${glib.dev}"
-  ] ++ optional enableAirplay2 [
+  ] ++ optionals enableAirplay2 [
     unixtools.xxd
   ];
 
diff --git a/pkgs/servers/teleport/generic.nix b/pkgs/servers/teleport/generic.nix
index 87719f03eb72..2f39a3425d00 100644
--- a/pkgs/servers/teleport/generic.nix
+++ b/pkgs/servers/teleport/generic.nix
@@ -85,7 +85,7 @@ let
       hash = pnpmHash;
     } else null;
 
-    nativeBuildInputs = [ nodejs ] ++ lib.optional (lib.versionAtLeast version "15") [
+    nativeBuildInputs = [ nodejs ] ++ lib.optionals (lib.versionAtLeast version "15") [
       binaryen
       cargo
       nodejs
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b3eb0e74dc68..63dd6ee9d158 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -926,7 +926,7 @@ self: super:
       "--with-xkb-bin-directory=${xorg.xkbcomp}/bin"
       "--with-xkb-path=${xorg.xkeyboardconfig}/share/X11/xkb"
       "--with-xkb-output=$out/share/X11/xkb/compiled"
-    ] ++ lib.optional stdenv.isDarwin [
+    ] ++ lib.optionals stdenv.isDarwin [
       "--without-dtrace"
     ];
 
@@ -935,7 +935,7 @@ self: super:
       xorg.libXfont2
       xorg.xtrans
       xorg.libxcvt
-    ] ++ lib.optional stdenv.isDarwin [ Xplugin ];
+    ] ++ lib.optionals stdenv.isDarwin [ Xplugin ];
   });
 
   lndir = super.lndir.overrideAttrs (attrs: {
diff --git a/pkgs/tools/bootloaders/refind/default.nix b/pkgs/tools/bootloaders/refind/default.nix
index 9c4cda573e58..77ae08d90e1a 100644
--- a/pkgs/tools/bootloaders/refind/default.nix
+++ b/pkgs/tools/bootloaders/refind/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
       "EFICRT0=${gnu-efi}/lib"
       "HOSTARCH=${hostarch}"
       "ARCH=${hostarch}"
-    ] ++ lib.optional stdenv.isAarch64 [
+    ] ++ lib.optionals stdenv.isAarch64 [
       # aarch64 is special for GNU-EFI, see BUILDING.txt
       "GNUEFI_ARM64_TARGET_SUPPORT=y"
     ];
diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
index b2c310bc5f40..38b5aa1d8b2b 100644
--- a/pkgs/tools/misc/lesspipe/default.nix
+++ b/pkgs/tools/misc/lesspipe/default.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
           "mdcat" "pandoc" "docx2txt" "libreoffice" "pptx2md" "mdcat" "xlscat" "odt2txt" "wvText" "antiword" "catdoc"
           "broken_catppt" "sxw2txt" "groff" "mandoc" "unrtf" "dvi2tty" "pod2text" "perldoc" "h5dump" "ncdump" "matdump"
           "djvutxt" "openssl" "gpg" "plistutil" "plutil" "id3v2" "csvlook" "jq" "zlib-flate" "lessfilter"
-        ] ++ lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) [
+        ] ++ lib.optionals (stdenv.isDarwin || stdenv.isFreeBSD) [
           # resholve only identifies this on darwin/bsd
           # call site is guarded by || so it's safe to leave dynamic
           "locale"
diff --git a/pkgs/tools/networking/tcpdump/default.nix b/pkgs/tools/networking/tcpdump/default.nix
index 996466901201..ee4e455db2e5 100644
--- a/pkgs/tools/networking/tcpdump/default.nix
+++ b/pkgs/tools/networking/tcpdump/default.nix
@@ -13,13 +13,13 @@ stdenv.mkDerivation rec {
     patchShebangs tests
   '';
 
-  nativeBuildInputs = lib.optional (stdenv.hostPlatform.isStatic) [ pkg-config ];
+  nativeBuildInputs = lib.optionals (stdenv.hostPlatform.isStatic) [ pkg-config ];
 
   nativeCheckInputs = [ perl ];
 
   buildInputs = [ libpcap ];
 
-  configureFlags = lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) "ac_cv_linux_vers=2";
+  configureFlags = lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [ "ac_cv_linux_vers=2" ];
 
   meta = with lib; {
     description = "Network sniffer";
diff --git a/pkgs/tools/security/cdxgen/default.nix b/pkgs/tools/security/cdxgen/default.nix
index c494598c10d2..aab30eff6519 100644
--- a/pkgs/tools/security/cdxgen/default.nix
+++ b/pkgs/tools/security/cdxgen/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     node-gyp # required for sqlite3 bindings
     pnpm_9.configHook
     python3 # required for sqlite3 bindings
-  ] ++ lib.optional stdenv.isDarwin [ xcbuild ];
+  ] ++ lib.optionals stdenv.isDarwin [ xcbuild ];
 
   pnpmDeps = pnpm_9.fetchDeps {
     inherit (finalAttrs) pname version src;
diff --git a/pkgs/tools/virtualization/mkosi/default.nix b/pkgs/tools/virtualization/mkosi/default.nix
index 4514280f7757..b65ba6441f64 100644
--- a/pkgs/tools/virtualization/mkosi/default.nix
+++ b/pkgs/tools/virtualization/mkosi/default.nix
@@ -85,7 +85,7 @@ buildPythonApplication rec {
     kmod
     systemdForMkosi
     util-linux
-  ] ++ lib.optional withQemu [
+  ] ++ lib.optionals withQemu [
     qemu
   ];
 
