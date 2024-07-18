From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] turbo: modernize
Date: Thu, 18 Jul 2024 23:56:42 +0000
Message-ID: <328295.patch.ea48e1561893@nixpkgs.nixlore.dev>
In-Reply-To: <328295@nixpkgs.nixlore.dev>
References: <328295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328295/commits/ea48e1561893af7fc77f5e90490fd6491bb7ccbe
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functionally this:

- Reduces occurrences of https://github.com/NixOS/nixpkgs/issues/208242
- Improve meta-attributes
- Fixes the meta-attributes of the wrapper
- Uses the preferred binary wrapper
- Runs the version test against the wrapper to ensure flags & dlopen
  calls work
---
 pkgs/by-name/tu/turbo-unwrapped/package.nix | 58 ++++++++++++---------
 pkgs/by-name/tu/turbo/package.nix           | 36 ++++++++++---
 2 files changed, 61 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/tu/turbo-unwrapped/package.nix b/pkgs/by-name/tu/turbo-unwrapped/package.nix
index 6107e27bfa12..f4938740ba42 100644
--- a/pkgs/by-name/tu/turbo-unwrapped/package.nix
+++ b/pkgs/by-name/tu/turbo-unwrapped/package.nix
@@ -2,79 +2,87 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  protobuf,
   rustPlatform,
-  pkg-config,
-  openssl,
+  capnproto,
+  darwin,
   extra-cmake-modules,
   fontconfig,
-  rust-jemalloc-sys,
-  testers,
-  turbo,
   nix-update-script,
-  darwin,
-  capnproto,
+  openssl,
+  pkg-config,
+  protobuf,
+  rust-jemalloc-sys,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "turbo-unwrapped";
   version = "1.13.2";
+
   src = fetchFromGitHub {
     owner = "vercel";
     repo = "turbo";
     rev = "v${version}";
     hash = "sha256-q1BxBAjfHyGDaH/IywPw9qnZJjzeU4tu2CyUWbnd6y8=";
   };
-  cargoBuildFlags = [
-    "--package"
-    "turbo"
-  ];
-  RELEASE_TURBO_CLI = "true";
 
   cargoLock = {
     lockFile = ./Cargo.lock;
     outputHashes."tui-term-0.1.8" = "sha256-MNeVnF141uNWbjqXEbHwXnMTkCnvIteb5v40HpEK6D4=";
   };
 
-  RUSTC_BOOTSTRAP = 1;
   nativeBuildInputs = [
-    pkg-config
+    capnproto
     extra-cmake-modules
+    pkg-config
     protobuf
-    capnproto
   ];
+
   buildInputs =
     [
-      openssl
       fontconfig
+      openssl
       rust-jemalloc-sys
     ]
     ++ lib.optionals stdenv.isDarwin (
       with darwin.apple_sdk_11_0.frameworks;
       [
-        IOKit
-        CoreServices
         CoreFoundation
+        CoreServices
+        IOKit
       ]
     );
 
+  cargoBuildFlags = [
+    "--package"
+    "turbo"
+  ];
+
   # Browser tests time out with chromium and google-chrome
   doCheck = false;
 
+  env = {
+    # TODO: do we need this?
+    # https://github.com/vercel/turbo/blob/8de0996c8fe310ff45c4583e9629abd9455bb350/.github/workflows/turborepo-release.yml#L18
+    RELEASE_TURBO_CLI = "true";
+
+    # nightly features are used
+    RUSTC_BOOTSTRAP = 1;
+  };
+
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "^\d+\.\d+\.\d+$"
+        "'v(\d+\.\d+\.\d+)'"
       ];
     };
-    tests.version = testers.testVersion { package = turbo; };
   };
 
-  meta = with lib; {
+  meta = {
     description = "High-performance build system for JavaScript and TypeScript codebases";
-    mainProgram = "turbo";
     homepage = "https://turbo.build/";
-    maintainers = with maintainers; [ dlip ];
-    license = licenses.mpl20;
+    changelog = "https://github.com/vercel/turbo/releases/tag/v${version}";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ dlip ];
+    mainProgram = "turbo";
   };
 }
diff --git a/pkgs/by-name/tu/turbo/package.nix b/pkgs/by-name/tu/turbo/package.nix
index 0a291bb15bb4..c1966e982117 100644
--- a/pkgs/by-name/tu/turbo/package.nix
+++ b/pkgs/by-name/tu/turbo/package.nix
@@ -1,22 +1,42 @@
 {
   lib,
   symlinkJoin,
-  makeWrapper,
+  makeBinaryWrapper,
+  testers,
+  turbo,
   turbo-unwrapped,
+  # https://turbo.build/repo/docs/telemetry
   disableTelemetry ? true,
   disableUpdateNotifier ? true,
 }:
 
-symlinkJoin {
+symlinkJoin rec {
   pname = "turbo";
-  name = "turbo-${turbo-unwrapped.version}";
-  inherit (turbo-unwrapped) version meta;
-  nativeBuildInputs = [ makeWrapper ];
+  inherit (turbo-unwrapped) version;
+  name = "${pname}-${version}";
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
   paths = [ turbo-unwrapped ];
+
   postBuild = ''
-    rm $out/bin/turbo
-    makeWrapper ${turbo-unwrapped}/bin/turbo $out/bin/turbo \
+    wrapProgram $out/bin/turbo \
       ${lib.optionalString disableTelemetry "--set TURBO_TELEMETRY_DISABLED 1"} \
-      ${lib.optionalString disableUpdateNotifier "--add-flags --no-update-notifier"}
+      ${lib.optionalString disableUpdateNotifier "--set TURBO_NO_UPDATE_NOTIFIER 1"}
   '';
+
+  passthru = {
+    tests.version = testers.testVersion { package = turbo; };
+  };
+
+  meta = {
+    inherit (turbo-unwrapped.meta)
+      description
+      homepage
+      changelog
+      license
+      mainProgram
+      maintainers
+      ;
+  };
 }
