From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: add passthru.tests.cli-help
Date: Wed, 06 Mar 2024 22:20:45 +0000
Message-ID: <293880.patch.a95a0b39c2ff@nixpkgs.nixlore.dev>
In-Reply-To: <293880@nixpkgs.nixlore.dev>
References: <293880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293880/commits/a95a0b39c2ffacd119afea68b743246590251fd0
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add package test cli-help to test basic CLI functionality.
---
 pkgs/applications/editors/vscode/generic.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index b7fe7d2712a6..3520bf18d92e 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , makeDesktopItem
+, runCommandLocal
 , unzip
 , libsecret
 , libXScrnSaver
@@ -115,9 +116,17 @@ in
   inherit pname version src sourceRoot dontFixup;
 
   passthru = {
-    inherit executableName longName tests updateScript;
+    inherit executableName longName updateScript;
     fhs = fhs { };
     fhsWithPackages = f: fhs { additionalPkgs = f; };
+    tests = tests // lib.optionalAttrs meta.license.free or false {
+      cli-help = runCommandLocal "test-vscodium-cli-help" {
+        nativeBuildInputs = [ finalAttrs.finalPackage ];
+      } ''
+        set -eu -o pipefail
+        ${lib.escapeShellArg finalAttrs.finalPackage.meta.mainProgram} --help | tee "$out"
+      '';
+    };
   } // lib.optionalAttrs (vscodeServer != null) {
     inherit rev vscodeServer;
   };
