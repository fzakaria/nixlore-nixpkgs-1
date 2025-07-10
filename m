From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.libssh2: unbreak
Date: Thu, 10 Jul 2025 12:53:13 +0000
Message-ID: <424042.patch.21e82a732d47@nixpkgs.nixlore.dev>
In-Reply-To: <424042@nixpkgs.nixlore.dev>
References: <424042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424042/commits/21e82a732d4704d4b31a6dfcf08c3b7d8fbc9864
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix        | 13 +++++++++++++
 .../configuration-hackage2nix/broken.yaml           |  1 -
 .../haskell-modules/hackage-packages.nix            |  2 --
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7ad4f26b778f..473448614e57 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3218,6 +3218,19 @@ with haskellLib;
   # and therefore aren't uploaded to hackage
   # Needs to be fixed upstream
   haskore = dontCheck (doJailbreak super.haskore);
+
+  # 2025-07-10: Hackage release is outdated, https://github.com/portnov/libssh2-hs/issues/77
+  libssh2 = overrideSrc {
+    version = "unstable-2025-04-03";
+    src =
+      pkgs.fetchFromGitHub {
+        owner = "portnov";
+        repo = "libssh2-hs";
+        rev = "d35fa047cd872a73cd4db83aa3185463ac88a1d7";
+        sha256 = "sha256-m3VVx9mgI3OqtWHC8qY63/Wns808q5iITD5regdMILo=";
+      }
+      + "/libssh2";
+  } super.libssh2;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 75bb85edb152..3c0c74b74598 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3574,7 +3574,6 @@ broken-packages:
   - libriscv # failure in job https://hydra.nixos.org/build/295122867 at 2025-04-22
   - libsecp256k1 # failure in job https://hydra.nixos.org/build/234441559 at 2023-09-13
   - libsodium # failure in job https://hydra.nixos.org/build/243816565 at 2024-01-01
-  - libssh2 # failure in job https://hydra.nixos.org/build/295095049 at 2025-04-22
   - libstackexchange # failure in job https://hydra.nixos.org/build/295095048 at 2025-04-22
   - libsystemd-daemon # failure in job https://hydra.nixos.org/build/233207090 at 2023-09-02
   - libtagc # failure in job https://hydra.nixos.org/build/233223631 at 2023-09-02
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 26fe60fec9cf..e3c844852fb4 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -414096,8 +414096,6 @@ self: {
       libraryToolDepends = [ c2hs ];
       description = "FFI bindings to libssh2 SSH2 client library (http://libssh2.org/)";
       license = lib.licenses.bsd3;
-      hydraPlatforms = lib.platforms.none;
-      broken = true;
     }
   ) { inherit (pkgs) libssh2; };
 
