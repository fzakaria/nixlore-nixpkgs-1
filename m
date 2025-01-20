From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gurk-rs: move to pkgs/by-name
Date: Mon, 20 Jan 2025 10:38:53 +0000
Message-ID: <375301.patch.34691a0b28ea@nixpkgs.nixlore.dev>
In-Reply-To: <375301@nixpkgs.nixlore.dev>
References: <375301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375301/commits/34691a0b28eac4d160e885c8711533e18c09d87c
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/5c6a9a5d8026c80f68395d6a40f9a0776300c79f/pkgs/by-name/README.md#L79-L114
---
 .../instant-messengers/gurk-rs/default.nix    | 69 ------------------
 pkgs/by-name/gu/gurk-rs/package.nix           | 72 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 3 files changed, 72 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
 create mode 100644 pkgs/by-name/gu/gurk-rs/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix b/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
deleted file mode 100644
index ef466182c9bd..000000000000
--- a/pkgs/applications/networking/instant-messengers/gurk-rs/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  stdenv,
-  lib,
-  protobuf,
-  rustPlatform,
-  fetchFromGitHub,
-  Cocoa,
-  pkgsBuildHost,
-  openssl,
-  pkg-config,
-  versionCheckHook,
-  nix-update-script,
-  gurk-rs,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "gurk-rs";
-  version = "0.6.0";
-
-  src = fetchFromGitHub {
-    owner = "boxdot";
-    repo = "gurk-rs";
-    tag = "v${version}";
-    hash = "sha256-FPbEtk2A7qs/85VsmfV1uPsVZ7V5WKhMKeWrzUt5L4w=";
-  };
-
-  postPatch = ''
-    rm .cargo/config.toml
-  '';
-
-  useFetchCargoVendor = true;
-
-  cargoHash = "sha256-yLZKat6NNZkbyTpAVpOvDAbbNajh4Vaebc7fmK0I3Mc=";
-
-  nativeBuildInputs = [
-    protobuf
-    pkg-config
-  ];
-
-  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
-
-  NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
-    "-framework"
-    "AppKit"
-  ];
-
-  PROTOC = "${pkgsBuildHost.protobuf}/bin/protoc";
-
-  OPENSSL_NO_VENDOR = true;
-
-  useNextest = true;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
-  versionCheckProgramArg = [ "--version" ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
-    description = "Signal Messenger client for terminal";
-    mainProgram = "gurk";
-    homepage = "https://github.com/boxdot/gurk-rs";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ devhell ];
-  };
-}
diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
new file mode 100644
index 000000000000..0fda74becec4
--- /dev/null
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -0,0 +1,72 @@
+{
+  stdenv,
+  lib,
+  protobuf,
+  rustPlatform,
+  fetchFromGitHub,
+  darwin,
+  pkgsBuildHost,
+  openssl,
+  pkg-config,
+  versionCheckHook,
+  nix-update-script,
+  gurk-rs,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) Cocoa;
+in
+rustPlatform.buildRustPackage rec {
+  pname = "gurk-rs";
+  version = "0.6.0";
+
+  src = fetchFromGitHub {
+    owner = "boxdot";
+    repo = "gurk-rs";
+    tag = "v${version}";
+    hash = "sha256-FPbEtk2A7qs/85VsmfV1uPsVZ7V5WKhMKeWrzUt5L4w=";
+  };
+
+  postPatch = ''
+    rm .cargo/config.toml
+  '';
+
+  useFetchCargoVendor = true;
+
+  cargoHash = "sha256-yLZKat6NNZkbyTpAVpOvDAbbNajh4Vaebc7fmK0I3Mc=";
+
+  nativeBuildInputs = [
+    protobuf
+    pkg-config
+  ];
+
+  buildInputs = [ openssl ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
+
+  NIX_LDFLAGS = lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) [
+    "-framework"
+    "AppKit"
+  ];
+
+  PROTOC = "${pkgsBuildHost.protobuf}/bin/protoc";
+
+  OPENSSL_NO_VENDOR = true;
+
+  useNextest = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
+  versionCheckProgramArg = [ "--version" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Signal Messenger client for terminal";
+    mainProgram = "gurk";
+    homepage = "https://github.com/boxdot/gurk-rs";
+    license = licenses.agpl3Only;
+    maintainers = with maintainers; [ devhell ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 80afbd9a89c4..9d59a84400be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13455,10 +13455,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  gurk-rs = callPackage ../applications/networking/instant-messengers/gurk-rs {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   puddletag = libsForQt5.callPackage ../applications/audio/puddletag { };
 
   welle-io = qt6Packages.callPackage ../applications/radio/welle-io { };
