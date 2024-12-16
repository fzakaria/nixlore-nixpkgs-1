From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uiua{,-unstable}: use lib.fix to reference self
Date: Mon, 16 Dec 2024 22:11:50 +0000
Message-ID: <365712.patch.f8b8916a5939@nixpkgs.nixlore.dev>
In-Reply-To: <365712@nixpkgs.nixlore.dev>
References: <365712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365712/commits/f8b8916a593957dd639e09239936db3d0a91009f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uiua/package.nix | 89 +++++++++++++++++---------------
 1 file changed, 46 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ui/uiua/package.nix b/pkgs/by-name/ui/uiua/package.nix
index 98395017fb67..2de2eba66bd9 100644
--- a/pkgs/by-name/ui/uiua/package.nix
+++ b/pkgs/by-name/ui/uiua/package.nix
@@ -10,9 +10,7 @@
   alsa-lib,
   webcamSupport ? false,
 
-  # passthru.tests.run
   runCommand,
-  uiua,
 
   unstable ? false,
 }:
@@ -20,51 +18,56 @@
 let
   versionInfo = import (if unstable then ./unstable.nix else ./stable.nix);
 in
-rustPlatform.buildRustPackage rec {
-  pname = "uiua";
-  inherit (versionInfo) version cargoHash;
 
-  src = fetchFromGitHub {
-    owner = "uiua-lang";
-    repo = "uiua";
-    inherit (versionInfo) rev hash;
-  };
+# buildRustPackage doesn't support finalAttrs, so we can't use finalPackage for the tests
+lib.fix (
+  uiua:
+  rustPlatform.buildRustPackage rec {
+    pname = "uiua";
+    inherit (versionInfo) version cargoHash;
 
-  nativeBuildInputs =
-    lib.optionals (webcamSupport || stdenv.hostPlatform.isDarwin) [ rustPlatform.bindgenHook ]
-    ++ lib.optionals audioSupport [ pkg-config ];
+    src = fetchFromGitHub {
+      owner = "uiua-lang";
+      repo = "uiua";
+      inherit (versionInfo) rev hash;
+    };
 
-  buildInputs =
-    [ libffi ] # we force dynamic linking our own libffi below
-    ++ lib.optionals (audioSupport && stdenv.hostPlatform.isLinux) [ alsa-lib ];
+    nativeBuildInputs =
+      lib.optionals (webcamSupport || stdenv.hostPlatform.isDarwin) [ rustPlatform.bindgenHook ]
+      ++ lib.optionals audioSupport [ pkg-config ];
 
-  buildFeatures =
-    [ "libffi/system" ] # force libffi to be linked dynamically instead of rebuilding it
-    ++ lib.optional audioSupport "audio"
-    ++ lib.optional webcamSupport "webcam";
+    buildInputs =
+      [ libffi ] # we force dynamic linking our own libffi below
+      ++ lib.optionals (audioSupport && stdenv.hostPlatform.isLinux) [ alsa-lib ];
 
-  passthru.updateScript = versionInfo.updateScript;
-  passthru.tests.run = runCommand "uiua-test-run" { nativeBuildInputs = [ uiua ]; } ''
-    uiua init
-    diff -U3 --color=auto <(uiua run main.ua) <(echo '"Hello, World!"')
-    touch $out
-  '';
+    buildFeatures =
+      [ "libffi/system" ] # force libffi to be linked dynamically instead of rebuilding it
+      ++ lib.optional audioSupport "audio"
+      ++ lib.optional webcamSupport "webcam";
 
-  meta = {
-    changelog = "https://github.com/uiua-lang/uiua/blob/${src.rev}/changelog.md";
-    description = "Stack-oriented array programming language with a focus on simplicity, beauty, and tacit code";
-    longDescription = ''
-      Uiua combines the stack-oriented and array-oriented paradigms in a single
-      language. Combining these already terse paradigms results in code with a very
-      high information density and little syntactic noise.
+    passthru.updateScript = versionInfo.updateScript;
+    passthru.tests.run = runCommand "uiua-test-run" { nativeBuildInputs = [ uiua ]; } ''
+      uiua init
+      diff -U3 --color=auto <(uiua run main.ua) <(echo '"Hello, World!"')
+      touch $out
     '';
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
+
+    meta = {
+      changelog = "https://github.com/uiua-lang/uiua/blob/${src.rev}/changelog.md";
+      description = "Stack-oriented array programming language with a focus on simplicity, beauty, and tacit code";
+      longDescription = ''
+        Uiua combines the stack-oriented and array-oriented paradigms in a single
+        language. Combining these already terse paradigms results in code with a very
+        high information density and little syntactic noise.
+      '';
+      homepage = "https://www.uiua.org/";
+      license = lib.licenses.mit;
+      mainProgram = "uiua";
+      maintainers = with lib.maintainers; [
+        cafkafk
+        tomasajt
+        defelo
+      ];
+    };
+  }
+)
