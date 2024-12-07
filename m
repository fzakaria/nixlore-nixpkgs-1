From: "Coca" <coca16622@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] uiua: rename `package.nix` to `generic.nix` in preparation for multiple versions
Date: Sat, 07 Dec 2024 01:59:13 +0000
Message-ID: <362649.patch.62fe958a075d@nixpkgs.nixlore.dev>
In-Reply-To: <362649@nixpkgs.nixlore.dev>
References: <362649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362649/commits/62fe958a075d45591841cb086afe64c7dd863673
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, git wouldn't be able to detect and flag this as a rename and
as such would lose us valuable history when using git blame or git log.
---
 pkgs/by-name/ui/uiua/generic.nix | 72 ++++++++++++++++++++++++++++++++
 pkgs/by-name/ui/uiua/package.nix | 72 --------------------------------
 2 files changed, 72 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/ui/uiua/generic.nix
 delete mode 100644 pkgs/by-name/ui/uiua/package.nix

diff --git a/pkgs/by-name/ui/uiua/generic.nix b/pkgs/by-name/ui/uiua/generic.nix
new file mode 100644
index 000000000000..9c3de766bcff
--- /dev/null
+++ b/pkgs/by-name/ui/uiua/generic.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+
+  darwin,
+  audioSupport ? true,
+  alsa-lib,
+  webcamSupport ? false,
+
+  # passthru.tests.run
+  runCommand,
+  uiua,
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) AppKit AudioUnit CoreServices;
+in
+rustPlatform.buildRustPackage rec {
+  pname = "uiua";
+  version = "0.13.0";
+
+  src = fetchFromGitHub {
+    owner = "uiua-lang";
+    repo = "uiua";
+    rev = version;
+    hash = "sha256-5IqJ/lvozXzc7LRUzxpG04M3Nir+3h+GoL7dqTgC9J8=";
+  };
+
+  cargoHash = "sha256-0hbE2ZH7daw/VQLe51CxOIborABDF0x00kTyx9NCs9g=";
+
+  nativeBuildInputs =
+    lib.optionals (webcamSupport || stdenv.hostPlatform.isDarwin) [ rustPlatform.bindgenHook ]
+    ++ lib.optionals audioSupport [ pkg-config ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      AppKit
+      CoreServices
+    ]
+    ++ lib.optionals (audioSupport && stdenv.hostPlatform.isDarwin) [ AudioUnit ]
+    ++ lib.optionals (audioSupport && stdenv.hostPlatform.isLinux) [ alsa-lib ];
+
+  buildFeatures = lib.optional audioSupport "audio" ++ lib.optional webcamSupport "webcam";
+
+  passthru.updateScript = ./update.sh;
+  passthru.tests.run = runCommand "uiua-test-run" { nativeBuildInputs = [ uiua ]; } ''
+    uiua init
+    diff -U3 --color=auto <(uiua run main.ua) <(echo '"Hello, World!"')
+    touch $out
+  '';
+
+  meta = {
+    changelog = "https://github.com/uiua-lang/uiua/blob/${src.rev}/changelog.md";
+    description = "Stack-oriented array programming language with a focus on simplicity, beauty, and tacit code";
+    longDescription = ''
+      Uiua combines the stack-oriented and array-oriented paradigms in a single
+      language. Combining these already terse paradigms results in code with a very
+      high information density and little syntactic noise.
+    '';
+    homepage = "https://www.uiua.org/";
+    license = lib.licenses.mit;
+    mainProgram = "uiua";
+    maintainers = with lib.maintainers; [
+      cafkafk
+      tomasajt
+      defelo
+    ];
+  };
+}
diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
deleted file mode 100644
index 9c3de766bcff..000000000000
--- a/pkgs/by-name/ui/uiua/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-
-  darwin,
-  audioSupport ? true,
-  alsa-lib,
-  webcamSupport ? false,
-
-  # passthru.tests.run
-  runCommand,
-  uiua,
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks) AppKit AudioUnit CoreServices;
-in
-rustPlatform.buildRustPackage rec {
-  pname = "uiua";
-  version = "0.13.0";
-
-  src = fetchFromGitHub {
-    owner = "uiua-lang";
-    repo = "uiua";
-    rev = version;
-    hash = "sha256-5IqJ/lvozXzc7LRUzxpG04M3Nir+3h+GoL7dqTgC9J8=";
-  };
-
-  cargoHash = "sha256-0hbE2ZH7daw/VQLe51CxOIborABDF0x00kTyx9NCs9g=";
-
-  nativeBuildInputs =
-    lib.optionals (webcamSupport || stdenv.hostPlatform.isDarwin) [ rustPlatform.bindgenHook ]
-    ++ lib.optionals audioSupport [ pkg-config ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      AppKit
-      CoreServices
-    ]
-    ++ lib.optionals (audioSupport && stdenv.hostPlatform.isDarwin) [ AudioUnit ]
-    ++ lib.optionals (audioSupport && stdenv.hostPlatform.isLinux) [ alsa-lib ];
-
-  buildFeatures = lib.optional audioSupport "audio" ++ lib.optional webcamSupport "webcam";
-
-  passthru.updateScript = ./update.sh;
-  passthru.tests.run = runCommand "uiua-test-run" { nativeBuildInputs = [ uiua ]; } ''
-    uiua init
-    diff -U3 --color=auto <(uiua run main.ua) <(echo '"Hello, World!"')
-    touch $out
-  '';
-
-  meta = {
-    changelog = "https://github.com/uiua-lang/uiua/blob/${src.rev}/changelog.md";
-    description = "Stack-oriented array programming language with a focus on simplicity, beauty, and tacit code";
-    longDescription = ''
-      Uiua combines the stack-oriented and array-oriented paradigms in a single
-      language. Combining these already terse paradigms results in code with a very
-      high information density and little syntactic noise.
-    '';
-    homepage = "https://www.uiua.org/";
-    license = lib.licenses.mit;
-    mainProgram = "uiua";
-    maintainers = with lib.maintainers; [
-      cafkafk
-      tomasajt
-      defelo
-    ];
-  };
-}
