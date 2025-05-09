From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixosTests.darling: drop
Date: Fri, 09 May 2025 23:36:39 +0000
Message-ID: <405727.patch.7eaa783b2b66@nixpkgs.nixlore.dev>
In-Reply-To: <405727@nixpkgs.nixlore.dev>
References: <405727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405727/commits/7eaa783b2b66a56df951bd23363a684535c28130
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 -
 nixos/tests/darling.nix   | 52 ---------------------------------------
 2 files changed, 53 deletions(-)
 delete mode 100644 nixos/tests/darling.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f0e816446511..05e356f591ae 100644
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
