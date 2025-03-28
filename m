From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-signal: 0.8.0 -> 0.8.1
Date: Fri, 28 Mar 2025 09:23:20 +0000
Message-ID: <393944.patch.7eebbccf7b15@nixpkgs.nixlore.dev>
In-Reply-To: <393944@nixpkgs.nixlore.dev>
References: <393944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393944/commits/7eebbccf7b15e3c40da5cf9a139e6ea8498404d2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mautrix/signal/releases/tag/v0.8.1

Also moved mautrix-signal to pkgs/by-name

Signed-off-by: Sumner Evans <me@sumnerevans.com>
(cherry picked from commit fb373485629648370d820cfe228416f13f522685)
---
 pkgs/by-name/li/libsignal-ffi/package.nix  |  6 +-
 pkgs/by-name/ma/mautrix-signal/package.nix | 75 ++++++++++++++++++++++
 pkgs/servers/mautrix-signal/default.nix    | 75 ----------------------
 pkgs/top-level/all-packages.nix            |  2 -
 4 files changed, 78 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/ma/mautrix-signal/package.nix
 delete mode 100644 pkgs/servers/mautrix-signal/default.nix

diff --git a/pkgs/by-name/li/libsignal-ffi/package.nix b/pkgs/by-name/li/libsignal-ffi/package.nix
index 441622494ecd..c474a86bfdfe 100644
--- a/pkgs/by-name/li/libsignal-ffi/package.nix
+++ b/pkgs/by-name/li/libsignal-ffi/package.nix
@@ -22,14 +22,14 @@ rustPlatform.buildRustPackage rec {
   pname = "libsignal-ffi";
   # must match the version used in mautrix-signal
   # see https://github.com/mautrix/signal/issues/401
-  version = "0.66.2";
+  version = "0.67.4";
 
   src = fetchFromGitHub {
     fetchSubmodules = true;
     owner = "signalapp";
     repo = "libsignal";
     tag = "v${version}";
-    hash = "sha256-V7w+77X1a2Uga/RUCqppY3THbAktaPN+DLrze4UwfHM=";
+    hash = "sha256-s7vTzAOWKvGCkrWcxDcKptsmxvW5VxrF5X9Vfkjj1jA=";
   };
 
   buildInputs = lib.optional stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.Security ];
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
   env.NIX_LDFLAGS = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-a3Xb37gFs7GWk8/9cFdaC9tsYCv/MQGJ78r5YCQ0DOo=";
+  cargoHash = "sha256-wxBbq4WtqzHbdro+tm2hU6JVwTgC2X/Cx9po+ndgECg=";
 
   cargoBuildFlags = [
     "-p"
diff --git a/pkgs/by-name/ma/mautrix-signal/package.nix b/pkgs/by-name/ma/mautrix-signal/package.nix
new file mode 100644
index 000000000000..86d66e59c493
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-signal/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  olm,
+  libsignal-ffi,
+  versionCheckHook,
+  # This option enables the use of an experimental pure-Go implementation of
+  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
+  # is not recommended by the mautrix developers, but they are interested in
+  # people trying it out in non-production-critical environments and reporting
+  # any issues they run into.
+  withGoolm ? false,
+}:
+
+let
+  cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
+in
+buildGoModule rec {
+  pname = "mautrix-signal";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "signal";
+    tag = "v${version}";
+    hash = "sha256-w27e+gOnKsjYVSDAk8Wp7fx32igSg3sKqYyM6yUX088=";
+  };
+
+  buildInputs =
+    (lib.optional (!withGoolm) olm)
+    ++ (lib.optional withGoolm stdenv.cc.cc.lib)
+    ++ [
+      # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
+      # see https://github.com/mautrix/signal/issues/401
+      libsignal-ffi
+    ];
+
+  tags = lib.optional withGoolm "goolm";
+
+  CGO_LDFLAGS = lib.optional withGoolm [ cppStdLib ];
+
+  vendorHash = "sha256-UXloMc9XaJe096zwdHup2DiIoXqimNjSgQRuVXbV080=";
+
+  doCheck = true;
+  preCheck =
+    ''
+      # Needed by the tests to be able to find libstdc++
+      export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
+    ''
+    + (lib.optionalString (!withGoolm) ''
+      # When using libolm, the tests need explicit linking to libstdc++
+      export CGO_LDFLAGS="${cppStdLib}"
+    '');
+
+  postCheck = ''
+    unset LD_LIBRARY_PATH
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mautrix/signal";
+    description = "Matrix-Signal puppeting bridge";
+    license = licenses.agpl3Plus;
+    maintainers = with maintainers; [
+      niklaskorz
+      ma27
+    ];
+    mainProgram = "mautrix-signal";
+  };
+}
diff --git a/pkgs/servers/mautrix-signal/default.nix b/pkgs/servers/mautrix-signal/default.nix
deleted file mode 100644
index 2559b4f1f47d..000000000000
--- a/pkgs/servers/mautrix-signal/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  olm,
-  libsignal-ffi,
-  versionCheckHook,
-  # This option enables the use of an experimental pure-Go implementation of
-  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
-  # is not recommended by the mautrix developers, but they are interested in
-  # people trying it out in non-production-critical environments and reporting
-  # any issues they run into.
-  withGoolm ? false,
-}:
-
-let
-  cppStdLib = if stdenv.hostPlatform.isDarwin then "-lc++" else "-lstdc++";
-in
-buildGoModule rec {
-  pname = "mautrix-signal";
-  version = "0.8.0";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "signal";
-    tag = "v${version}";
-    hash = "sha256-/x71et9lqx8VTOz6G4R5Rz54vjZT7CzXy72m9Mc6pUI=";
-  };
-
-  buildInputs =
-    (lib.optional (!withGoolm) olm)
-    ++ (lib.optional withGoolm stdenv.cc.cc.lib)
-    ++ [
-      # must match the version used in https://github.com/mautrix/signal/tree/main/pkg/libsignalgo
-      # see https://github.com/mautrix/signal/issues/401
-      libsignal-ffi
-    ];
-
-  tags = lib.optional withGoolm "goolm";
-
-  CGO_LDFLAGS = lib.optional withGoolm [ cppStdLib ];
-
-  vendorHash = "sha256-nulCcnnQD3cgk4ntWeUwY/+izTxhJCLV0XJRx1h8emY=";
-
-  doCheck = true;
-  preCheck =
-    ''
-      # Needed by the tests to be able to find libstdc++
-      export LD_LIBRARY_PATH="${stdenv.cc.cc.lib}/lib:$LD_LIBRARY_PATH"
-    ''
-    + (lib.optionalString (!withGoolm) ''
-      # When using libolm, the tests need explicit linking to libstdc++
-      export CGO_LDFLAGS="${cppStdLib}"
-    '');
-
-  postCheck = ''
-    unset LD_LIBRARY_PATH
-  '';
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = [ "--version" ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mautrix/signal";
-    description = "Matrix-Signal puppeting bridge";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [
-      niklaskorz
-      ma27
-    ];
-    mainProgram = "mautrix-signal";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cefc96f287eb..47cc77b11ce9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4182,8 +4182,6 @@ with pkgs;
 
   maubot = with python3Packages; toPythonApplication maubot;
 
-  mautrix-signal = recurseIntoAttrs (callPackage ../servers/mautrix-signal { });
-
   mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
 
   m2r = with python3Packages; toPythonApplication m2r;
