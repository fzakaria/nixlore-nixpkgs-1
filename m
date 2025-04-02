From: "Cole Helbling" <cole.e.helbling@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "flake: fix `nix flake check --all-systems --no-build` again"
Date: Wed, 02 Apr 2025 19:16:35 +0000
Message-ID: <395564.patch.d3d4238e6b08@nixpkgs.nixlore.dev>
In-Reply-To: <395564@nixpkgs.nixlore.dev>
References: <395564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395564/commits/d3d4238e6b086e32447d73a004bc1bd63940bd1d
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/eval.yml | 3 ---
 flake.nix                  | 4 ----
 2 files changed, 7 deletions(-)

diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index e8fff3cb20d8..82781f96c736 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -75,9 +75,6 @@ jobs:
         with:
           extra_nix_config: sandbox = true
 
-      - name: Ensure flake outputs on all systems still evaluate
-        run: nix --experimental-features 'nix-command flakes' flake check --all-systems --no-build
-
       - name: Query nixpkgs with aliases enabled to check for basic syntax errors
         run: |
           time nix-env -I ./nixpkgs -f ./nixpkgs -qa '*' --option restrict-eval true --option allow-import-from-derivation false >/dev/null
diff --git a/flake.nix b/flake.nix
index c594afafd5f7..a82bb383c062 100644
--- a/flake.nix
+++ b/flake.nix
@@ -107,10 +107,6 @@
               self.legacyPackages.${system}.stdenv.hostPlatform.isLinux
               # Exclude power64 due to "libressl is not available on the requested hostPlatform" with hostPlatform being power64
               && !self.legacyPackages.${system}.targetPlatform.isPower64
-              # Exclude armv6l-linux because "cannot bootstrap GHC on this platform ('armv6l-linux' with libc 'defaultLibc')"
-              && system != "armv6l-linux"
-              # Exclude riscv64-linux because "cannot bootstrap GHC on this platform ('riscv64-linux' with libc 'defaultLibc')"
-              && system != "riscv64-linux"
             )
             {
               # Test that ensures that the nixosSystem function can accept a lib argument
