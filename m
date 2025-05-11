From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] ci/manual-nixos: init
Date: Sun, 11 May 2025 10:28:41 +0000
Message-ID: <406136.patch.2ac64d8aafe9@nixpkgs.nixlore.dev>
In-Reply-To: <406136@nixpkgs.nixlore.dev>
References: <406136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406136/commits/2ac64d8aafe97c97b2566a607d91668716467995
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS manual can now be built locally the same way as in CI with:

  nix-build ci -A manual-nixos

(cherry picked from commit 89520b962a78d01b484c139095def6599675d1f3)
---
 .github/workflows/manual-nixos-v2.yml | 2 +-
 ci/default.nix                        | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index 26fa03aba9b4..d69cf3bbf409 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -46,7 +46,7 @@ jobs:
 
       - name: Build NixOS manual
         id: build-manual
-        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.${{ matrix.system }}
+        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true ci -A manual --argstr system ${{ matrix.system }}
 
       - name: Upload NixOS manual
         uses: actions/upload-artifact@ea165f8d65b6e75b540449e92b4886f43607fa02 # v4.6.2
diff --git a/ci/default.nix b/ci/default.nix
index ae1522fdac68..8ac8c55c4c35 100644
--- a/ci/default.nix
+++ b/ci/default.nix
@@ -82,4 +82,5 @@ in
 
   # CI jobs
   lib-tests = import ../lib/tests/release.nix { inherit pkgs; };
+  manual-nixos = (import ../nixos/release.nix { }).manual.${system} or null;
 }
