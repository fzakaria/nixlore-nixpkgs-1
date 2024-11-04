From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rio: format with nixfmt-rfc-style
Date: Mon, 04 Nov 2024 07:59:18 +0000
Message-ID: <353597.patch.224709bbf01f@nixpkgs.nixlore.dev>
In-Reply-To: <353597@nixpkgs.nixlore.dev>
References: <353597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353597/commits/224709bbf01f39ba5137d38db8257f8a8ba8a948
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../terminal-emulators/rio/default.nix        | 192 ++++++++++--------
 1 file changed, 106 insertions(+), 86 deletions(-)

diff --git a/pkgs/applications/terminal-emulators/rio/default.nix b/pkgs/applications/terminal-emulators/rio/default.nix
index 1ab6a8bb2c15..af28b721a612 100644
--- a/pkgs/applications/terminal-emulators/rio/default.nix
+++ b/pkgs/applications/terminal-emulators/rio/default.nix
@@ -1,51 +1,55 @@
-{ lib
-, stdenv
-, darwin
-, fetchFromGitHub
-, rustPlatform
-, nixosTests
-, nix-update-script
-
-, autoPatchelfHook
-, cmake
-, ncurses
-, pkg-config
-
-, gcc-unwrapped
-, fontconfig
-, libGL
-, vulkan-loader
-, libxkbcommon
-
-, withX11 ? !stdenv.hostPlatform.isDarwin
-, libX11
-, libXcursor
-, libXi
-, libXrandr
-, libxcb
-
-, withWayland ? !stdenv.hostPlatform.isDarwin
-, wayland
-
-, testers
-, rio
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  rustPlatform,
+  nixosTests,
+  nix-update-script,
+
+  autoPatchelfHook,
+  cmake,
+  ncurses,
+  pkg-config,
+
+  gcc-unwrapped,
+  fontconfig,
+  libGL,
+  vulkan-loader,
+  libxkbcommon,
+
+  withX11 ? !stdenv.hostPlatform.isDarwin,
+  libX11,
+  libXcursor,
+  libXi,
+  libXrandr,
+  libxcb,
+
+  withWayland ? !stdenv.hostPlatform.isDarwin,
+  wayland,
+
+  testers,
+  rio,
 }:
 let
-  rlinkLibs = lib.optionals stdenv.hostPlatform.isLinux [
-    (lib.getLib gcc-unwrapped)
-    fontconfig
-    libGL
-    libxkbcommon
-    vulkan-loader
-  ] ++ lib.optionals withX11 [
-    libX11
-    libXcursor
-    libXi
-    libXrandr
-    libxcb
-  ] ++ lib.optionals withWayland [
-    wayland
-  ];
+  rlinkLibs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      (lib.getLib gcc-unwrapped)
+      fontconfig
+      libGL
+      libxkbcommon
+      vulkan-loader
+    ]
+    ++ lib.optionals withX11 [
+      libX11
+      libXcursor
+      libXi
+      libXrandr
+      libxcb
+    ]
+    ++ lib.optionals withWayland [
+      wayland
+    ];
 in
 rustPlatform.buildRustPackage rec {
   pname = "rio";
@@ -60,69 +64,85 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-yGOvY5+ThSey/k8ilTTC0CzaOIJtc4hDYmdrHJC3HyE=";
 
-  nativeBuildInputs = [
-    ncurses
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    cmake
-    pkg-config
-    autoPatchelfHook
-  ];
+  nativeBuildInputs =
+    [
+      ncurses
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      cmake
+      pkg-config
+      autoPatchelfHook
+    ];
 
   runtimeDependencies = rlinkLibs;
 
-  buildInputs = rlinkLibs ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.libutil
-  ];
+  buildInputs =
+    rlinkLibs
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.libutil
+    ];
 
-  outputs = [ "out" "terminfo" ];
+  outputs = [
+    "out"
+    "terminfo"
+  ];
 
   buildNoDefaultFeatures = true;
-  buildFeatures = [ ]
-    ++ lib.optional withX11 "x11"
-    ++ lib.optional withWayland "wayland";
+  buildFeatures = [ ] ++ lib.optional withX11 "x11" ++ lib.optional withWayland "wayland";
 
   checkFlags = [
     # Fail to run in sandbox environment.
     "--skip=sys::unix::eventedfd::EventedFd"
   ];
 
-  postInstall = ''
-    install -D -m 644 misc/rio.desktop -t $out/share/applications
-    install -D -m 644 misc/logo.svg \
-                      $out/share/icons/hicolor/scalable/apps/rio.svg
-
-    install -dm 755 "$terminfo/share/terminfo/r/"
-    tic -xe rio,rio-direct -o "$terminfo/share/terminfo" misc/rio.terminfo
-    mkdir -p $out/nix-support
-    echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/Applications/
-    mv misc/osx/Rio.app/ $out/Applications/
-    mkdir $out/Applications/Rio.app/Contents/MacOS/
-    ln -s $out/bin/rio $out/Applications/Rio.app/Contents/MacOS/
-  '';
+  postInstall =
+    ''
+      install -D -m 644 misc/rio.desktop -t $out/share/applications
+      install -D -m 644 misc/logo.svg \
+                        $out/share/icons/hicolor/scalable/apps/rio.svg
+
+      install -dm 755 "$terminfo/share/terminfo/r/"
+      tic -xe rio,rio-direct -o "$terminfo/share/terminfo" misc/rio.terminfo
+      mkdir -p $out/nix-support
+      echo "$terminfo" >> $out/nix-support/propagated-user-env-packages
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir $out/Applications/
+      mv misc/osx/Rio.app/ $out/Applications/
+      mkdir $out/Applications/Rio.app/Contents/MacOS/
+      ln -s $out/bin/rio $out/Applications/Rio.app/Contents/MacOS/
+    '';
 
   passthru = {
     updateScript = nix-update-script {
-      extraArgs = [ "--version-regex" "v([0-9.]+)" ];
+      extraArgs = [
+        "--version-regex"
+        "v([0-9.]+)"
+      ];
     };
 
-    tests = {
-      version = testers.testVersion { package = rio; };
-    } // lib.optionalAttrs stdenv.buildPlatform.isLinux {
-      # FIXME: Restrict test execution inside nixosTests for Linux devices as ofborg
-      # 'passthru.tests' nixosTests are failing on Darwin architectures.
-      #
-      # Ref: https://github.com/NixOS/nixpkgs/issues/345825
-      test = nixosTests.terminal-emulators.rio;
-    };
+    tests =
+      {
+        version = testers.testVersion { package = rio; };
+      }
+      // lib.optionalAttrs stdenv.buildPlatform.isLinux {
+        # FIXME: Restrict test execution inside nixosTests for Linux devices as ofborg
+        # 'passthru.tests' nixosTests are failing on Darwin architectures.
+        #
+        # Ref: https://github.com/NixOS/nixpkgs/issues/345825
+        test = nixosTests.terminal-emulators.rio;
+      };
   };
 
   meta = {
     description = "Hardware-accelerated GPU terminal emulator powered by WebGPU";
     homepage = "https://raphamorim.io/rio";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ tornax otavio oluceps ];
+    maintainers = with lib.maintainers; [
+      tornax
+      otavio
+      oluceps
+    ];
     platforms = lib.platforms.unix;
     changelog = "https://github.com/raphamorim/rio/blob/v${version}/docs/docs/releases.md";
     mainProgram = "rio";
