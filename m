From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nixosTests.darling: drop
Date: Wed, 14 May 2025 10:23:05 +0000
Message-ID: <406990.patch.4678abb1855c@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/4678abb1855c9d6e175f54a7bb3351743c3ff1d5
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 -
 nixos/tests/darling.nix   | 52 ---------------------------------------
 2 files changed, 53 deletions(-)
 delete mode 100644 nixos/tests/darling.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 50fb8a3119be..c2793c276fa4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -373,7 +373,6 @@ in
   croc = handleTest ./croc.nix { };
   cross-seed = runTest ./cross-seed.nix;
   cyrus-imap = runTest ./cyrus-imap.nix;
-  darling = handleTest ./darling.nix { };
   darling-dmg = runTest ./darling-dmg.nix;
   dae = handleTest ./dae.nix { };
   davis = runTest ./davis.nix;
diff --git a/nixos/tests/darling.nix b/nixos/tests/darling.nix
deleted file mode 100644
index 8514aac918ed..000000000000
--- a/nixos/tests/darling.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
-
-  let
-    # Well, we _can_ cross-compile from Linux :)
-    hello =
-      pkgs.runCommand "hello"
-        {
-          sdk = "${pkgs.darling.sdk}/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk";
-          nativeBuildInputs = with pkgs.llvmPackages_14; [
-            clang-unwrapped
-            lld
-          ];
-          src = pkgs.writeText "hello.c" ''
-            #include <stdio.h>
-            int main() {
-              printf("Hello, Darling!\n");
-              return 0;
-            }
-          '';
-        }
-        ''
-          clang \
-            -target x86_64-apple-darwin \
-            -fuse-ld=lld \
-            -nostdinc -nostdlib \
-            -mmacosx-version-min=10.15 \
-            --sysroot $sdk \
-            -isystem $sdk/usr/include \
-            -L $sdk/usr/lib -lSystem \
-            $src -o $out
-        '';
-  in
-  {
-    name = "darling";
-
-    meta.maintainers = with lib.maintainers; [ zhaofengli ];
-
-    nodes.machine = {
-      programs.darling.enable = true;
-    };
-
-    testScript = ''
-      start_all()
-
-      # Darling holds stdout until the server is shutdown
-      machine.succeed("darling ${hello} >hello.out")
-      machine.succeed("grep Hello hello.out")
-      machine.succeed("darling shutdown")
-    '';
-  }
-)
