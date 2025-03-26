From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] workflows/manual-nixos-v2: split platforms into separate artifacts
Date: Wed, 26 Mar 2025 21:09:06 +0000
Message-ID: <393510.patch.f0b472873c43@nixpkgs.nixlore.dev>
In-Reply-To: <393510@nixpkgs.nixlore.dev>
References: <393510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393510/commits/f0b472873c43a20df51872565d00504e1ac72bf7
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 395137abb201062f030f92d1efaeb540b561696d)
---
 .github/workflows/manual-nixos-v2.yml | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
index fcd70d1b594f..e7d3057f656f 100644
--- a/.github/workflows/manual-nixos-v2.yml
+++ b/.github/workflows/manual-nixos-v2.yml
@@ -42,9 +42,16 @@ jobs:
           nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux -o result-x86_64-linux
           nix-build --option restrict-eval true nixos/release.nix -A manual.aarch64-linux -o result-aarch64-linux
 
-      - name: Upload NixOS manual
+      - name: Upload NixOS manual for x86_64
         uses: actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1 # v4.6.1
         with:
-          name: nixos-manual-result
-          path: result-**
+          name: nixos-manual-x86_64-linux
+          path: result-x86_64-linux
+          if-no-files-found: error
+
+      - name: Upload NixOS manual for aarch64
+        uses: actions/upload-artifact@4cec3d8aa04e39d1a68397de0c4cd6fb9dce8ec1 # v4.6.1
+        with:
+          name: nixos-manual-aarch64-linux
+          path: result-aarch64-linux
           if-no-files-found: error
