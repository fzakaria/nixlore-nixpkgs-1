From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] treewide: use new cargo fetcher nixfmt part
Date: Tue, 19 Nov 2024 13:20:03 +0000
Message-ID: <357266.patch.5a9e7c1b02f6@nixpkgs.nixlore.dev>
In-Reply-To: <357266@nixpkgs.nixlore.dev>
References: <357266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357266/commits/5a9e7c1b02f62fcea19b7efaa67a769d44997e7a
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjdns/package.nix             |  60 ++++-----
 pkgs/by-name/ll/lldap/package.nix             | 114 ++++++++++--------
 pkgs/by-name/vo/volta/package.nix             |   8 +-
 .../rust-synapse-compress-state/default.nix   |  20 ++-
 pkgs/servers/rustdesk-server/default.nix      |  42 ++++---
 pkgs/tools/audio/yabridgectl/default.nix      |  19 +--
 pkgs/tools/games/ajour/default.nix            |  57 +++++----
 pkgs/tools/graphics/gifski/default.nix        |  11 +-
 pkgs/tools/misc/asciinema-agg/default.nix     |   8 +-
 pkgs/tools/misc/freshfetch/default.nix        |  19 +--
 pkgs/tools/networking/tunnelto/default.nix    |  17 +--
 pkgs/tools/networking/veilid/default.nix      |  41 ++++---
 pkgs/tools/system/zenith/default.nix          |  18 +--
 pkgs/tools/text/ripgrep-all/default.nix       |  38 +++---
 14 files changed, 282 insertions(+), 190 deletions(-)

diff --git a/pkgs/by-name/cj/cjdns/package.nix b/pkgs/by-name/cj/cjdns/package.nix
index c60e853a7d21..9d4bd485c799 100644
--- a/pkgs/by-name/cj/cjdns/package.nix
+++ b/pkgs/by-name/cj/cjdns/package.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, nodejs
-, which
-, python39
-, libuv
-, util-linux
-, nixosTests
-, libsodium
-, pkg-config
-, substituteAll
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  nodejs,
+  which,
+  python39,
+  libuv,
+  util-linux,
+  nixosTests,
+  libsodium,
+  pkg-config,
+  substituteAll,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -38,12 +39,14 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  nativeBuildInputs = [
-    which
-    python39
-    nodejs
-    pkg-config
-  ] ++
+  nativeBuildInputs =
+    [
+      which
+      python39
+      nodejs
+      pkg-config
+    ]
+    ++
     # for flock
     lib.optional stdenv.hostPlatform.isLinux util-linux;
 
@@ -53,14 +56,17 @@ rustPlatform.buildRustPackage rec {
   ];
 
   env.SODIUM_USE_PKG_CONFIG = 1;
-  env.NIX_CFLAGS_COMPILE = toString ([
-    "-O2"
-    "-Wno-error=array-bounds"
-    "-Wno-error=stringop-overflow"
-    "-Wno-error=stringop-truncation"
-  ] ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") [
-    "-Wno-error=stringop-overread"
-  ]);
+  env.NIX_CFLAGS_COMPILE = toString (
+    [
+      "-O2"
+      "-Wno-error=array-bounds"
+      "-Wno-error=stringop-overflow"
+      "-Wno-error=stringop-truncation"
+    ]
+    ++ lib.optionals (stdenv.cc.isGNU && lib.versionAtLeast stdenv.cc.version "11") [
+      "-Wno-error=stringop-overread"
+    ]
+  );
 
   passthru.tests.basic = nixosTests.cjdns;
 
diff --git a/pkgs/by-name/ll/lldap/package.nix b/pkgs/by-name/ll/lldap/package.nix
index cad8c501fe9e..d805eaa61624 100644
--- a/pkgs/by-name/ll/lldap/package.nix
+++ b/pkgs/by-name/ll/lldap/package.nix
@@ -1,13 +1,14 @@
-{ binaryen
-, fetchFromGitHub
-, lib
-, lldap
-, nixosTests
-, rustPlatform
-, rustc
-, wasm-bindgen-cli
-, wasm-pack
-, which
+{
+  binaryen,
+  fetchFromGitHub,
+  lib,
+  lldap,
+  nixosTests,
+  rustPlatform,
+  rustc,
+  wasm-bindgen-cli,
+  wasm-pack,
+  which,
 }:
 
 let
@@ -35,50 +36,69 @@ let
 
   };
 
-  frontend = rustPlatform.buildRustPackage (commonDerivationAttrs // {
-    pname = commonDerivationAttrs.pname + "-frontend";
+  frontend = rustPlatform.buildRustPackage (
+    commonDerivationAttrs
+    // {
+      pname = commonDerivationAttrs.pname + "-frontend";
 
-    nativeBuildInputs = [
-      wasm-pack wasm-bindgen-cli binaryen which rustc rustc.llvmPackages.lld
-    ];
+      nativeBuildInputs = [
+        wasm-pack
+        wasm-bindgen-cli
+        binaryen
+        which
+        rustc
+        rustc.llvmPackages.lld
+      ];
 
-    buildPhase = ''
-      HOME=`pwd` ./app/build.sh
-    '';
+      buildPhase = ''
+        HOME=`pwd` ./app/build.sh
+      '';
 
-    installPhase = ''
-      mkdir -p $out
-      cp -R app/{index.html,pkg,static} $out/
-    '';
+      installPhase = ''
+        mkdir -p $out
+        cp -R app/{index.html,pkg,static} $out/
+      '';
 
-    doCheck = false;
-  });
+      doCheck = false;
+    }
+  );
 
-in rustPlatform.buildRustPackage (commonDerivationAttrs // {
-  cargoBuildFlags = [ "-p" "lldap" "-p" "lldap_migration_tool" "-p" "lldap_set_password" ];
+in
+rustPlatform.buildRustPackage (
+  commonDerivationAttrs
+  // {
+    cargoBuildFlags = [
+      "-p"
+      "lldap"
+      "-p"
+      "lldap_migration_tool"
+      "-p"
+      "lldap_set_password"
+    ];
 
-  patches = [
-    ./0001-parameterize-frontend-location.patch
-  ];
+    patches = [
+      ./0001-parameterize-frontend-location.patch
+    ];
 
-  postPatch = ''
-    substituteInPlace server/src/infra/tcp_server.rs --subst-var-by frontend '${frontend}'
-  '';
+    postPatch = ''
+      substituteInPlace server/src/infra/tcp_server.rs --subst-var-by frontend '${frontend}'
+    '';
 
-  passthru = {
-    inherit frontend;
-    tests = {
-      inherit (nixosTests) lldap;
+    passthru = {
+      inherit frontend;
+      tests = {
+        inherit (nixosTests) lldap;
+      };
     };
-  };
 
-  meta = with lib; {
-    description = "Lightweight authentication server that provides an opinionated, simplified LDAP interface for authentication";
-    homepage = "https://github.com/lldap/lldap";
-    changelog = "https://github.com/lldap/lldap/blob/v${lldap.version}/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ bendlas ];
-    mainProgram = "lldap";
-  };
-})
+    meta = with lib; {
+      description = "Lightweight authentication server that provides an opinionated, simplified LDAP interface for authentication";
+      homepage = "https://github.com/lldap/lldap";
+      changelog = "https://github.com/lldap/lldap/blob/v${lldap.version}/CHANGELOG.md";
+      license = licenses.gpl3Only;
+      platforms = platforms.linux;
+      maintainers = with maintainers; [ bendlas ];
+      mainProgram = "lldap";
+    };
+  }
+)
diff --git a/pkgs/by-name/vo/volta/package.nix b/pkgs/by-name/vo/volta/package.nix
index c49145e0a9d6..fd9b22836f55 100644
--- a/pkgs/by-name/vo/volta/package.nix
+++ b/pkgs/by-name/vo/volta/package.nix
@@ -27,8 +27,12 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
-  buildInputs = [ installShellFiles ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security libiconv ];
+  buildInputs =
+    [ installShellFiles ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+      libiconv
+    ];
 
   HOME = "$TMPDIR";
 
diff --git a/pkgs/servers/matrix-synapse/tools/rust-synapse-compress-state/default.nix b/pkgs/servers/matrix-synapse/tools/rust-synapse-compress-state/default.nix
index de1cc21cf47d..67c8f7497834 100644
--- a/pkgs/servers/matrix-synapse/tools/rust-synapse-compress-state/default.nix
+++ b/pkgs/servers/matrix-synapse/tools/rust-synapse-compress-state/default.nix
@@ -1,4 +1,12 @@
-{ lib, stdenv, rustPlatform, python3, fetchFromGitHub, pkg-config, openssl }:
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  python3,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "rust-synapse-compress-state";
@@ -25,7 +33,10 @@ rustPlatform.buildRustPackage rec {
   # Needed to get openssl-sys to use pkgconfig.
   env.OPENSSL_NO_VENDOR = 1;
 
-  nativeBuildInputs = [ python3 pkg-config ];
+  nativeBuildInputs = [
+    python3
+    pkg-config
+  ];
 
   buildInputs = [ openssl ];
 
@@ -34,6 +45,9 @@ rustPlatform.buildRustPackage rec {
     description = "Tool to compress some state in a Synapse instance's database";
     homepage = "https://github.com/matrix-org/rust-synapse-compress-state";
     license = licenses.asl20;
-    maintainers = with maintainers; [ hexa maralorn ];
+    maintainers = with maintainers; [
+      hexa
+      maralorn
+    ];
   };
 }
diff --git a/pkgs/servers/rustdesk-server/default.nix b/pkgs/servers/rustdesk-server/default.nix
index 3b6ddf3bb1ec..d8c7d0c364f5 100644
--- a/pkgs/servers/rustdesk-server/default.nix
+++ b/pkgs/servers/rustdesk-server/default.nix
@@ -1,14 +1,15 @@
-{ stdenv
-, lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, libsodium
-, Security
-, sqlite
-, nix-update-script
-, testers
-, rustdesk-server
+{
+  stdenv,
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libsodium,
+  Security,
+  sqlite,
+  nix-update-script,
+  testers,
+  rustdesk-server,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -35,12 +36,14 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
 
-  buildInputs = [
-    libsodium
-    sqlite
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Security
-  ];
+  buildInputs =
+    [
+      libsodium
+      sqlite
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Security
+    ];
 
   passthru = {
     updateScript = nix-update-script { };
@@ -57,6 +60,9 @@ rustPlatform.buildRustPackage rec {
     changelog = "https://github.com/rustdesk/rustdesk-server/releases/tag/${version}";
     license = licenses.agpl3Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ gaelreyrol tjni ];
+    maintainers = with maintainers; [
+      gaelreyrol
+      tjni
+    ];
   };
 }
diff --git a/pkgs/tools/audio/yabridgectl/default.nix b/pkgs/tools/audio/yabridgectl/default.nix
index 98b078056da1..4e69dc8462da 100644
--- a/pkgs/tools/audio/yabridgectl/default.nix
+++ b/pkgs/tools/audio/yabridgectl/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, yabridge
-, makeWrapper
-, wine
+{
+  lib,
+  rustPlatform,
+  yabridge,
+  makeWrapper,
+  wine,
 }:
 
 rustPlatform.buildRustPackage {
@@ -32,9 +33,11 @@ rustPlatform.buildRustPackage {
 
   postFixup = ''
     wrapProgram "$out/bin/yabridgectl" \
-      --prefix PATH : ${lib.makeBinPath [
-        wine # winedump
-      ]}
+      --prefix PATH : ${
+        lib.makeBinPath [
+          wine # winedump
+        ]
+      }
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
index 5ed670a77de6..d0e4dc5285ce 100644
--- a/pkgs/tools/games/ajour/default.nix
+++ b/pkgs/tools/games/ajour/default.nix
@@ -1,26 +1,27 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, rustPlatform
-, autoPatchelfHook
-, cmake
-, makeWrapper
-, pkg-config
-, python3
-, expat
-, freetype
-, kdialog
-, zenity
-, openssl
-, libglvnd
-, libX11
-, libxcb
-, libXcursor
-, libXi
-, libxkbcommon
-, libXrandr
-, vulkan-loader
-, wayland
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  autoPatchelfHook,
+  cmake,
+  makeWrapper,
+  pkg-config,
+  python3,
+  expat,
+  freetype,
+  kdialog,
+  zenity,
+  openssl,
+  libglvnd,
+  libX11,
+  libxcb,
+  libXcursor,
+  libXi,
+  libxkbcommon,
+  libXrandr,
+  vulkan-loader,
+  wayland,
 }:
 
 let
@@ -35,7 +36,8 @@ let
     wayland
   ];
 
-in rustPlatform.buildRustPackage rec {
+in
+rustPlatform.buildRustPackage rec {
   pname = "ajour";
   version = "1.3.2";
 
@@ -78,7 +80,12 @@ in rustPlatform.buildRustPackage rec {
 
   fixupPhase = ''
     patchelf --set-rpath "${lib.makeLibraryPath rpathLibs}:$(patchelf --print-rpath $out/bin/ajour)" $out/bin/ajour
-    wrapProgram $out/bin/ajour --prefix PATH ":" ${lib.makeBinPath [ zenity kdialog ]}
+    wrapProgram $out/bin/ajour --prefix PATH ":" ${
+      lib.makeBinPath [
+        zenity
+        kdialog
+      ]
+    }
   '';
 
   meta = with lib; {
diff --git a/pkgs/tools/graphics/gifski/default.nix b/pkgs/tools/graphics/gifski/default.nix
index 843916e74310..ba04086168ca 100644
--- a/pkgs/tools/graphics/gifski/default.nix
+++ b/pkgs/tools/graphics/gifski/default.nix
@@ -1,8 +1,9 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, ffmpeg
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  ffmpeg,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/tools/misc/asciinema-agg/default.nix b/pkgs/tools/misc/asciinema-agg/default.nix
index e7f7334de3e0..a053b7c191ed 100644
--- a/pkgs/tools/misc/asciinema-agg/default.nix
+++ b/pkgs/tools/misc/asciinema-agg/default.nix
@@ -1,4 +1,10 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, Security }:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  Security,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "agg";
diff --git a/pkgs/tools/misc/freshfetch/default.nix b/pkgs/tools/misc/freshfetch/default.nix
index ccbaa1f1bfa8..a8e327120484 100644
--- a/pkgs/tools/misc/freshfetch/default.nix
+++ b/pkgs/tools/misc/freshfetch/default.nix
@@ -1,12 +1,13 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, stdenv
-, AppKit
-, CoreFoundation
-, DiskArbitration
-, Foundation
-, IOKit
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  AppKit,
+  CoreFoundation,
+  DiskArbitration,
+  Foundation,
+  IOKit,
 }:
 
 rustPlatform.buildRustPackage rec {
diff --git a/pkgs/tools/networking/tunnelto/default.nix b/pkgs/tools/networking/tunnelto/default.nix
index 7f3129705950..575447084348 100644
--- a/pkgs/tools/networking/tunnelto/default.nix
+++ b/pkgs/tools/networking/tunnelto/default.nix
@@ -1,9 +1,11 @@
-{ lib, stdenv
-, rustPlatform
-, fetchFromGitHub
-, openssl
-, pkg-config
-, Security
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+  Security,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -26,7 +28,8 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ pkg-config ];
-  buildInputs = [ ]
+  buildInputs =
+    [ ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
 
diff --git a/pkgs/tools/networking/veilid/default.nix b/pkgs/tools/networking/veilid/default.nix
index 35e4166c85ab..dbe5b78331b6 100644
--- a/pkgs/tools/networking/veilid/default.nix
+++ b/pkgs/tools/networking/veilid/default.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenv
-, AppKit
-, Security
-, fetchFromGitLab
-, rustPlatform
-, protobuf
-, capnproto
-, cmake
-, testers
-, veilid
-, gitUpdater
+{
+  lib,
+  stdenv,
+  AppKit,
+  Security,
+  fetchFromGitLab,
+  rustPlatform,
+  protobuf,
+  capnproto,
+  cmake,
+  testers,
+  veilid,
+  gitUpdater,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,7 +40,10 @@ rustPlatform.buildRustPackage rec {
     protobuf
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ AppKit Security ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    AppKit
+    Security
+  ];
 
   cargoBuildFlags = [
     "--workspace"
@@ -49,7 +53,11 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false;
 
-  outputs = [ "out" "lib" "dev" ];
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
 
   postInstall = ''
     moveToOutput "lib" "$lib"
@@ -69,6 +77,9 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "veilid-server";
     homepage = "https://veilid.com";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ bbigras qbit ];
+    maintainers = with maintainers; [
+      bbigras
+      qbit
+    ];
   };
 }
diff --git a/pkgs/tools/system/zenith/default.nix b/pkgs/tools/system/zenith/default.nix
index ffb530600bd3..19f130f459c1 100644
--- a/pkgs/tools/system/zenith/default.nix
+++ b/pkgs/tools/system/zenith/default.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, IOKit
-, nvidiaSupport ? false
-, makeWrapper
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  IOKit,
+  nvidiaSupport ? false,
+  makeWrapper,
 }:
 
 assert nvidiaSupport -> stdenv.hostPlatform.isLinux;
@@ -44,7 +45,8 @@ rustPlatform.buildRustPackage rec {
   '';
 
   meta = with lib; {
-    description = "Sort of like top or htop but with zoom-able charts, network, and disk usage"
+    description =
+      "Sort of like top or htop but with zoom-able charts, network, and disk usage"
       + lib.optionalString nvidiaSupport ", and NVIDIA GPU usage";
     mainProgram = "zenith";
     homepage = "https://github.com/bvaisvil/zenith";
diff --git a/pkgs/tools/text/ripgrep-all/default.nix b/pkgs/tools/text/ripgrep-all/default.nix
index a44316517dc1..96473dab41ea 100644
--- a/pkgs/tools/text/ripgrep-all/default.nix
+++ b/pkgs/tools/text/ripgrep-all/default.nix
@@ -1,15 +1,16 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, rustPlatform
-, makeWrapper
-, ffmpeg
-, pandoc
-, poppler_utils
-, ripgrep
-, Security
-, zip
-, fzf
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  makeWrapper,
+  ffmpeg,
+  pandoc,
+  poppler_utils,
+  ripgrep,
+  Security,
+  zip,
+  fzf,
 }:
 
 let
@@ -21,7 +22,8 @@ let
     zip
     fzf
   ];
-in rustPlatform.buildRustPackage rec {
+in
+rustPlatform.buildRustPackage rec {
   pname = "ripgrep-all";
   version = "0.10.6";
 
@@ -42,7 +44,10 @@ in rustPlatform.buildRustPackage rec {
   # override debug=true set in Cargo.toml upstream
   RUSTFLAGS = "-C debuginfo=none";
 
-  nativeBuildInputs = [ makeWrapper poppler_utils ];
+  nativeBuildInputs = [
+    makeWrapper
+    poppler_utils
+  ];
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
 
   nativeCheckInputs = path;
@@ -66,7 +71,10 @@ in rustPlatform.buildRustPackage rec {
     '';
     homepage = "https://github.com/phiresky/ripgrep-all";
     license = with licenses; [ agpl3Plus ];
-    maintainers = with maintainers; [ zaninime ma27 ];
+    maintainers = with maintainers; [
+      zaninime
+      ma27
+    ];
     mainProgram = "rga";
   };
 }
