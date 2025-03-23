From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] workflows/manual-nixos-v2: split platforms into separate artifacts
Date: Sun, 23 Mar 2025 12:14:07 +0000
Message-ID: <392360.patch.656080f01ef9@nixpkgs.nixlore.dev>
In-Reply-To: <392360@nixpkgs.nixlore.dev>
References: <392360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392360/commits/656080f01ef9b426a0e0fb06d90e520ac1b375df
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
