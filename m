From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] workflows/manual-nixos-v2: use a matrix to build on different systems
Date: Wed, 26 Mar 2025 21:09:07 +0000
Message-ID: <393510.patch.0ab4a35ea3f7@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/0ab4a35ea3f79f11018702be57548589170f93f6
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So apparently we have to build the manual on hostPlatform.

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
(cherry picked from commit 861731dcf0ee5b5033d37f96c58a0d775e23cf07)
---
 .github/workflows/manual-nixos-v2.yml | 31 +++++++++++++--------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index e7d3057f656f..38c32e280075 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -19,7 +19,15 @@ permissions: {}
 jobs:
   nixos:
     name: nixos-manual-build
-    runs-on: ubuntu-24.04
+    strategy:
+      fail-fast: false
+      matrix:
+        system:
+          - x86_64-linux
+          - aarch64-linux
+    runs-on: >-
+      ${{ (matrix.system == 'x86_64-linux' && 'ubuntu-24.04')
+      || (matrix.system == 'aarch64-linux' && 'ubuntu-24.04-arm') }}
     steps:
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
         with:
@@ -36,22 +44,13 @@ jobs:
           name: nixpkgs-ci
           authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
 
-      - name: Building NixOS manual
-        run: |
-          export NIX_PATH=nixpkgs=$(pwd)
-          nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux -o result-x86_64-linux
-          nix-build --option restrict-eval true nixos/release.nix -A manual.aarch64-linux -o result-aarch64-linux
+      - name: Build NixOS manual
+        id: build-manual
+        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.${{ matrix.system }}
 
-      - name: Upload NixOS manual for x86_64
+      - name: Upload NixOS manual
         uses: actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1 # v4.6.1
         with:
-          name: nixos-manual-x86_64-linux
-          path: result-x86_64-linux
-          if-no-files-found: error
-
-      - name: Upload NixOS manual for aarch64
-        uses: actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1 # v4.6.1
-        with:
-          name: nixos-manual-aarch64-linux
-          path: result-aarch64-linux
+          name: nixos-manual-${{ matrix.system }}
+          path: result/
           if-no-files-found: error
