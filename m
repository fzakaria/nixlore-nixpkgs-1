From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] starship: emulate shell completions
Date: Sun, 27 Apr 2025 19:26:10 +0000
Message-ID: <402347.patch.045bdaaab425@nixpkgs.nixlore.dev>
In-Reply-To: <402347@nixpkgs.nixlore.dev>
References: <402347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402347/commits/045bdaaab4259af9a5b85a20c8bc1aa459597737
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see
https://nixos.org/manual/nixpkgs/unstable/#installshellfiles-installshellcompletion

(cherry picked from commit 8a06f7a8d0984b0f82aa2fe3746c96fccca715e7)
---
 pkgs/tools/misc/starship/default.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
index 152b51df10c1..dc1affff975b 100644
--- a/pkgs/tools/misc/starship/default.nix
+++ b/pkgs/tools/misc/starship/default.nix
@@ -10,6 +10,7 @@
   Security,
   Foundation,
   Cocoa,
+  buildPackages,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -50,12 +51,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mkdir -p $presetdir
       cp docs/public/presets/toml/*.toml $presetdir
     ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd starship \
-        --bash <($out/bin/starship completions bash) \
-        --fish <($out/bin/starship completions fish) \
-        --zsh <($out/bin/starship completions zsh)
-    '';
+    + lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (
+      let
+        emulator = stdenv.hostPlatform.emulator buildPackages;
+      in
+      ''
+        installShellCompletion --cmd starship \
+          --bash <(${emulator} $out/bin/starship completions bash) \
+          --fish <(${emulator} $out/bin/starship completions fish) \
+          --zsh <(${emulator} $out/bin/starship completions zsh)
+      ''
+    );
 
   useFetchCargoVendor = true;
   cargoHash = "sha256-B2CCrSH2aTcGEX96oBxl/27hNMdDpdd2vxdt0/nlN6I=";
